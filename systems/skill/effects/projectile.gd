class_name Projectile
extends SkillEffect
## Đạn bay thẳng. Xuyên qua [SkillData.pierce] mục tiêu; nổ khi trúng mục tiêu cuối, chạm tường,
## hoặc bay hết max_distance. Khi kết thúc sinh kỹ năng nối tiếp (followup_skill) nếu có.

@onready var _hitbox: HitboxComponent = $HitboxComponent
@onready var _sprite: Sprite2D = $Sprite2D
@onready var _light: PointLight2D = $PointLight2D
@onready var _trail: CPUParticles2D = $Trail

var _traveled := 0.0
var _hits := 0
var _finished := false


func _ready() -> void:
	global_position = context.origin + context.direction * context.skill.spawn_distance
	rotation = context.direction.angle()
	apply_texture(_sprite)
	_tint_by_element()
	_hitbox.scale = Vector2.ONE * size_factor()
	configure_hitbox(_hitbox)
	_hitbox.hit_landed.connect(_on_hit_landed)
	_hitbox.body_entered.connect(_on_body_entered)


## Ánh sáng + vệt đuôi theo màu nguyên tố (scene gốc màu băng).
func _tint_by_element() -> void:
	var element := StringName(context.skill.element)
	if element == Elements.ICE:
		return
	var color := Elements.color(element)
	_light.color = color
	var ramp := Gradient.new()
	ramp.set_color(0, Color(color.lightened(0.3), 0.9))
	ramp.set_color(1, Color(color, 0.0))
	_trail.color_ramp = ramp


func _physics_process(delta: float) -> void:
	if _finished:
		return
	var step := context.skill.speed * delta
	global_position += context.direction * step
	_traveled += step
	if _traveled >= context.skill.max_distance * context.reach:
		_finish(false)


func _on_hit_landed(hurtbox: HurtboxComponent) -> void:
	_hits += 1
	if _hits > context.skill.pierce:
		_finish(true)
	else:
		spawn_impact_vfx(hurtbox.global_position)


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
