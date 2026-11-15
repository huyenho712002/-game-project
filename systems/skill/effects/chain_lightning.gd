class_name ChainLightning
extends SkillEffect
## Sét chuỗi: đánh mục tiêu gần nhất phía trước (trong max_distance), rồi nhảy sang mục tiêu kế
## trong [SkillData.chain_range], tối đa [SkillData.chain_count] lần. Gây đòn trực tiếp qua
## HurtboxComponent.receive_hit (tìm hurtbox bằng truy vấn vật lý theo layer phe địch).
## Hình: tia zigzag (Line2D) mờ dần.

const FADE_TIME := 0.28
const JITTER := 5.0
const SEGMENT := 10.0
## Hệ số nới góc khi tìm mục tiêu đầu tiên (độ).
const FIRST_TARGET_ANGLE := 50.0

var _line: Line2D
var _done := false


func _ready() -> void:
	top_level = true
	global_position = Vector2.ZERO
	_line = Line2D.new()
	_line.width = 2.0
	_line.default_color = Elements.color(StringName(context.skill.element)).lightened(0.3)
	_line.texture_mode = Line2D.LINE_TEXTURE_NONE
	var mat := CanvasItemMaterial.new()
	mat.light_mode = CanvasItemMaterial.LIGHT_MODE_UNSHADED
	_line.material = mat
	add_child(_line)
	z_index = 30


func _physics_process(_delta: float) -> void:
	if _done:
		return
	_done = true
	var points: Array[Vector2] = [context.origin]
	var hit: Array[HurtboxComponent] = []
	var current := _first_target()
	var from := context.origin
	while current and hit.size() <= context.skill.chain_count:
		hit.append(current)
		var to := current.global_position
		current.receive_hit(make_damage_info(to - from))
		spawn_impact_vfx(to)
		points.append(to)
		from = to
		current = _nearest(to, context.skill.chain_range, hit)
	if hit.is_empty():
		points.append(context.origin + context.direction * minf(48.0, context.skill.max_distance))
	_draw_bolt(points)
	var tween := create_tween()
	tween.tween_property(_line, "modulate:a", 0.0, FADE_TIME)
	tween.tween_callback(_finish.bind(points[-1]))


func _finish(at: Vector2) -> void:
	spawn_end_vfx(at)
	queue_free()


func _first_target() -> HurtboxComponent:
	var best: HurtboxComponent = null
	var best_score := INF
	for hurtbox in _query(context.origin, context.skill.max_distance):
		var to := hurtbox.global_position - context.origin
		var angle := absf(rad_to_deg(context.direction.angle_to(to)))
		if angle > FIRST_TARGET_ANGLE:
			continue
		var score := to.length() * (1.0 + angle / 45.0)
		if score < best_score:
			best_score = score
			best = hurtbox
	return best


func _nearest(at: Vector2, radius: float, exclude: Array[HurtboxComponent]) -> HurtboxComponent:
	var best: HurtboxComponent = null
	var best_distance := INF
	for hurtbox in _query(at, radius):
		if hurtbox in exclude:
			continue
		var d := at.distance_squared_to(hurtbox.global_position)
		if d < best_distance:
			best_distance = d
			best = hurtbox
	return best


## Các HurtboxComponent phe địch trong vòng tròn.
func _query(at: Vector2, radius: float) -> Array[HurtboxComponent]:
	var result: Array[HurtboxComponent] = []
	if radius <= 0.0:
		return result
	var circle := CircleShape2D.new()
	circle.radius = radius
	var params := PhysicsShapeQueryParameters2D.new()
	params.shape = circle
	params.transform = Transform2D(0.0, at)
	params.collide_with_areas = true
	params.collide_with_bodies = false
	params.collision_mask = PhysicsLayers.hurtbox_layer(context.target_team)
	for hit: Dictionary in get_world_2d().direct_space_state.intersect_shape(params, 32):
		var hurtbox := hit["collider"] as HurtboxComponent
		if hurtbox and hurtbox.monitorable:
			result.append(hurtbox)
	return result


func _draw_bolt(points: Array[Vector2]) -> void:
	var zigzag := PackedVector2Array()
	for i in points.size() - 1:
		var a := points[i]
		var b := points[i + 1]
		var steps := maxi(1, int(a.distance_to(b) / SEGMENT))
		var normal := (b - a).orthogonal().normalized()
		for s in steps:
			var p := a.lerp(b, float(s) / steps)
			if s > 0:
				p += normal * randf_range(-JITTER, JITTER)
			zigzag.append(p)
	zigzag.append(points[-1])
	_line.points = zigzag
