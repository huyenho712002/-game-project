class_name Projectile
extends SkillEffect
## Đạn bay thẳng. Nổ khi trúng mục tiêu đầu tiên, chạm tường, hoặc bay hết max_distance.

@onready var _hitbox: HitboxComponent = $HitboxComponent

var _traveled := 0.0
var _finished := false


func _ready() -> void:
	global_position = context.origin + context.direction * context.skill.spawn_distance
	rotation = context.direction.angle()
	configure_hitbox(_hitbox)
	_hitbox.hit_landed.connect(_on_hit_landed)
	_hitbox.body_entered.connect(_on_body_entered)


func _physics_process(delta: float) -> void:
	if _finished:
		return
	var step := context.skill.speed * delta
	global_position += context.direction * step
	_traveled += step
	if _traveled >= context.skill.max_distance:
		_finish(false)


func _on_hit_landed(_hurtbox: HurtboxComponent) -> void:
	_finish(true)


func _on_body_entered(_body: Node2D) -> void:
	_finish(true)


func _finish(hit_something: bool) -> void:
	if _finished:
		return
	_finished = true
	_hitbox.active = false
	if hit_something:
		spawn_impact_vfx(global_position)
	spawn_end_vfx(global_position)
	queue_free()
