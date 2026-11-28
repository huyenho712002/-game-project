class_name HitboxComponent
extends Area2D
## Vùng GÂY đòn. Mỗi frame vật lý quét các HurtboxComponent của phe đối địch đang chồng lên.
## Layer/mask tự đặt theo target_team — không chỉnh tay trong scene.
##
## Người dùng: SkillEffect (chém, đạn), Enemy (sát thương chạm).

signal hit_landed(hurtbox: HurtboxComponent)

## Phe bị đánh.
@export var target_team: PhysicsLayers.Team = PhysicsLayers.Team.ENEMY
## true: mỗi mục tiêu chỉ trúng 1 lần (chém, đạn). false: trúng liên tục (sát thương chạm — dựa vào i-frame của hurtbox).
@export var one_hit_per_target := true
## Phát hiện tường (cho đạn). Bắt tín hiệu body_entered để xử lý.
@export var detect_world := false
@export var active := true

var damage := 0.0
var knockback := 0.0
var statuses: Array[StatusEffectData] = []
var source: Node
var element: StringName = Elements.NONE
var crit_chance := 0.0
var crit_damage := 1.5

var _already_hit: Array[HurtboxComponent] = []


func _ready() -> void:
	monitorable = false
	collision_layer = 0
	_update_mask()


func set_target_team(team: PhysicsLayers.Team) -> void:
	target_team = team
	_update_mask()


func reset_hits() -> void:
	_already_hit.clear()


func _physics_process(_delta: float) -> void:
	if not active:
		return
	for area in get_overlapping_areas():
		var hurtbox := area as HurtboxComponent
		if hurtbox == null or (one_hit_per_target and hurtbox in _already_hit):
			continue
		if hurtbox.receive_hit(_build_info(hurtbox)):
			if one_hit_per_target:
				_already_hit.append(hurtbox)
			hit_landed.emit(hurtbox)


func _build_info(hurtbox: HurtboxComponent) -> DamageInfo:
	var info := DamageInfo.new()
	info.amount = damage
	info.source = source if is_instance_valid(source) else null  # người ra đòn có thể đã chết khi đạn còn bay
	info.knockback = knockback
	info.statuses = statuses
	info.element = element
	info.crit_chance = crit_chance
	info.crit_damage = crit_damage
	info.direction = (hurtbox.global_position - global_position).normalized()
	return info


func _update_mask() -> void:
	collision_mask = PhysicsLayers.hurtbox_layer(target_team)
	if detect_world:
		collision_mask |= PhysicsLayers.WORLD
