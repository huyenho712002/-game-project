class_name AreaBlast
extends SkillEffect
## Nổ vùng tròn bán kính [SkillData.radius].
## Vị trí: điểm mục tiêu (at_target, giới hạn bởi max_distance) hoặc trước mặt (spawn_distance; 0 = quanh người dùng).
## [SkillData.telegraph_time] > 0: vẽ vòng cảnh báo trước khi nổ — cho người chơi kịp né đòn của boss.
## Vẽ bằng _draw (không cần ảnh), màu theo nguyên tố.

const FLASH_TIME := 0.25
const RING_WIDTH := 2.0

@onready var _hitbox: HitboxComponent = $HitboxComponent
@onready var _shape: CollisionShape2D = $HitboxComponent/CollisionShape2D

var _color := Color.WHITE
var _time := 0.0
var _exploded := false
var _active_left := 0.0


func _ready() -> void:
	global_position = _blast_position()
	_color = Elements.color(StringName(context.skill.element))
	var circle := CircleShape2D.new()
	circle.radius = maxf(4.0, context.skill.radius * context.size)
	_shape.shape = circle
	configure_hitbox(_hitbox)
	_hitbox.active = false
	_hitbox.hit_landed.connect(_on_hit_landed)
	if context.skill.telegraph_time <= 0.0:
		_explode()


func _blast_position() -> Vector2:
	var skill := context.skill
	if skill.at_target and context.target_point.is_finite():
		var offset := context.target_point - context.origin
		if skill.max_distance > 0.0:
			offset = offset.limit_length(skill.max_distance)
		return context.origin + offset
	return context.origin + context.direction * skill.spawn_distance


func _physics_process(delta: float) -> void:
	_time += delta
	if not _exploded and _time >= context.skill.telegraph_time:
		_explode()
	elif _exploded:
		_active_left -= delta
		if _active_left <= 0.0 and _hitbox.active:
			_hitbox.active = false
		if _time >= context.skill.telegraph_time + maxf(FLASH_TIME, context.skill.lifetime):
			spawn_end_vfx(global_position)
			queue_free()
	queue_redraw()


func _explode() -> void:
	_exploded = true
	_time = context.skill.telegraph_time
	_active_left = maxf(0.08, context.skill.lifetime)
	_hitbox.active = true
	if context.skill.cast_vfx:
		EventBus.vfx_requested.emit(context.skill.cast_vfx, global_position, 0.0)


func _on_hit_landed(hurtbox: HurtboxComponent) -> void:
	spawn_impact_vfx(hurtbox.global_position)


func _draw() -> void:
	var r := maxf(4.0, context.skill.radius * context.size)
	if not _exploded:
		var t := clampf(_time / maxf(0.01, context.skill.telegraph_time), 0.0, 1.0)
		draw_circle(Vector2.ZERO, r, Color(_color, 0.12))
		draw_circle(Vector2.ZERO, r * t, Color(_color, 0.25))
		draw_arc(Vector2.ZERO, r, 0.0, TAU, 40, Color(_color, 0.8), RING_WIDTH)
	else:
		var k := clampf((_time - context.skill.telegraph_time) / FLASH_TIME, 0.0, 1.0)
		draw_circle(Vector2.ZERO, r * (0.6 + 0.4 * k), Color(_color.lightened(0.4), 0.55 * (1.0 - k)))
		draw_arc(Vector2.ZERO, r * (0.8 + 0.35 * k), 0.0, TAU, 40, Color(_color, 1.0 - k), RING_WIDTH + 2.0 * (1.0 - k))
