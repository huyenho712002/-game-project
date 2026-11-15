class_name DashStrike
extends SkillEffect
## Lướt chém (Thiểm ảnh trảm): người thi triển lướt vụt theo hướng ngắm (DashComponent.force_dash, bất tử khi lướt),
## để lại ĐƯỜNG CẮT trên đất. Sau [SkillData.telegraph_time] đường cắt loé sáng, gây sát thương mọi mục tiêu trên đường.
## Thông số SkillData: max_distance = dài đường lướt (× reach), speed = tốc độ lướt,
## radius = nửa bề rộng vùng trúng (× size), lifetime = thời gian vùng trúng còn hiệu lực.

const FLASH_TIME := 0.3
const WALL_MARGIN := 10.0
const LINE_WIDTH := 1.5
const GLOW_WIDTH := 7.0

@onready var _hitbox: HitboxComponent = $HitboxComponent
@onready var _shape: CollisionShape2D = $HitboxComponent/CollisionShape2D
@onready var _line: Line2D = $Line
@onready var _glow: Line2D = $Glow

var _length := 0.0
var _dash_time := 0.0
var _time := 0.0
var _struck := false


func _ready() -> void:
	global_position = context.origin
	rotation = context.direction.angle()
	_length = _clear_length(context.skill.max_distance * context.reach)
	var dash_speed := maxf(1.0, context.skill.speed)
	_dash_time = _length / dash_speed
	var dash: DashComponent = null
	if is_instance_valid(context.caster):
		dash = context.caster.get(&"dash") as DashComponent
	if dash:
		dash.force_dash(context.direction, dash_speed, _dash_time, _dash_time + 0.15)

	var rect := RectangleShape2D.new()
	rect.size = Vector2(_length, context.skill.radius * 2.0 * context.size)
	_shape.shape = rect
	_shape.position = Vector2(_length / 2.0, 0.0)
	configure_hitbox(_hitbox)
	_hitbox.active = false
	_hitbox.hit_landed.connect(func(h: HurtboxComponent) -> void: spawn_impact_vfx(h.global_position))
	for line: Line2D in [_line, _glow]:
		line.points = PackedVector2Array([Vector2.ZERO, Vector2.ZERO])
	_glow.width = GLOW_WIDTH * context.size
	_line.width = LINE_WIDTH * context.size


func _physics_process(delta: float) -> void:
	_time += delta
	var drawn := minf(_length, _length * _time / maxf(0.01, _dash_time))
	_line.set_point_position(1, Vector2(drawn, 0))
	_glow.set_point_position(1, Vector2(drawn, 0))
	var strike_at := _dash_time + context.skill.telegraph_time
	if not _struck and _time >= strike_at:
		_strike()
	if _struck:
		var k := clampf((_time - strike_at) / FLASH_TIME, 0.0, 1.0)
		_hitbox.active = _time - strike_at < maxf(0.05, context.skill.lifetime)
		_line.width = LINE_WIDTH * context.size * (4.0 * (1.0 - k) + 0.5)
		_glow.width = GLOW_WIDTH * context.size * (1.0 + 1.5 * (1.0 - k))
		modulate.a = 1.0 - k
		if k >= 1.0:
			spawn_end_vfx(global_position)
			queue_free()
	else:
		# Đường cắt "rung" nhẹ trong lúc chờ nổ.
		_glow.default_color.a = 0.25 + 0.15 * sin(_time * 40.0)


func _strike() -> void:
	_struck = true
	_hitbox.active = true
	_glow.default_color.a = 0.8
	EventBus.camera_shake_requested.emit(3.0, 0.15)


## Độ dài đường lướt, dừng trước tường gần nhất.
func _clear_length(wanted: float) -> float:
	var from := context.caster.global_position if is_instance_valid(context.caster) else context.origin
	var query := PhysicsRayQueryParameters2D.create(from, from + context.direction * wanted, PhysicsLayers.WORLD)
	var hit := get_world_2d().direct_space_state.intersect_ray(query)
	if hit.is_empty():
		return wanted
	return maxf(8.0, from.distance_to(hit.position) - WALL_MARGIN)
