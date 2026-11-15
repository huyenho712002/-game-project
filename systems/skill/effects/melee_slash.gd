class_name MeleeSlash
extends SkillEffect
## Đòn chém hình vòng cung trước mặt người dùng.

## Tỉ lệ thời gian (đầu đòn) mà hitbox còn gây sát thương.
const ACTIVE_RATIO := 0.6

@onready var _hitbox: HitboxComponent = $HitboxComponent
@onready var _sprite: Sprite2D = $Sprite2D


func _ready() -> void:
	global_position = context.origin + context.direction * context.skill.spawn_distance
	rotation = context.direction.angle()
	apply_texture(_sprite)
	_hitbox.scale = Vector2.ONE * context.skill.effect_scale
	configure_hitbox(_hitbox)
	_hitbox.hit_landed.connect(_on_hit_landed)

	var lifetime := maxf(0.05, context.skill.lifetime)
	var tween := create_tween()
	tween.tween_interval(lifetime * ACTIVE_RATIO)
	tween.tween_callback(func() -> void: _hitbox.active = false)
	tween.tween_property(_sprite, "modulate:a", 0.0, lifetime * (1.0 - ACTIVE_RATIO))
	tween.tween_callback(_finish)


func _on_hit_landed(hurtbox: HurtboxComponent) -> void:
	spawn_impact_vfx(hurtbox.global_position)


func _finish() -> void:
	spawn_end_vfx(global_position)
	queue_free()
