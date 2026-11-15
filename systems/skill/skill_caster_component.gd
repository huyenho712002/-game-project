class_name SkillCasterComponent
extends Node
## Giữ danh sách kỹ năng theo slot + hồi chiêu, và thi triển kỹ năng.
## slot 0 = đòn đánh cơ bản, slot 1.. = kỹ năng.

const BASIC_SLOT := 0

@export var stats: StatsComponent
## Node thi triển (Player/Enemy) — lấy vị trí xuất phát.
@export var caster: Node2D
@export var team: PhysicsLayers.Team = PhysicsLayers.Team.PLAYER
## Lệch vị trí xuất phát so với chân nhân vật (thường là ngang ngực).
@export var cast_offset := Vector2(0, -16)
## true cho Player: phát EventBus.skill_cooldown_changed cho HUD.
@export var report_cooldowns := false

var _skills: Array[SkillData] = []
var _cooldowns: Array[float] = []
var _cooldown_totals: Array[float] = []


func setup(basic_attack: SkillData, skills: Array[SkillData]) -> void:
	_skills = [basic_attack]
	_skills.append_array(skills)
	_cooldowns.resize(_skills.size())
	_cooldowns.fill(0.0)
	_cooldown_totals.resize(_skills.size())
	_cooldown_totals.fill(0.0)


## Số slot (kể cả đòn cơ bản).
func slot_count() -> int:
	return _skills.size()


## Toàn bộ kỹ năng theo slot (bản sao) — Player gửi cho HUD.
func get_all_skills() -> Array[SkillData]:
	return _skills.duplicate()


func get_skill(slot: int) -> SkillData:
	return _skills[slot] if slot >= 0 and slot < _skills.size() else null


func is_ready(slot: int) -> bool:
	return get_skill(slot) != null and _cooldowns[slot] <= 0.0


func try_cast(slot: int, direction: Vector2) -> bool:
	if not is_ready(slot):
		return false
	var skill := _skills[slot]
	if skill.effect_scene == null:
		push_warning("Skill '%s' chưa có effect_scene" % skill.id)
		return false

	var ctx := SkillContext.new()
	ctx.skill = skill
	ctx.caster = caster
	ctx.origin = caster.global_position + cast_offset
	ctx.direction = direction.normalized() if not direction.is_zero_approx() else Vector2.RIGHT
	ctx.damage = skill.base_damage + _stat(StatIds.ATTACK_POWER) * skill.power_ratio
	ctx.target_team = PhysicsLayers.opponent(team)

	var effect := skill.effect_scene.instantiate() as SkillEffect
	effect.setup(ctx)
	_effect_layer().add_child(effect)
	if skill.cast_vfx:
		EventBus.vfx_requested.emit(skill.cast_vfx, ctx.origin, ctx.direction.angle())
	EventBus.skill_cast.emit(skill, ctx.origin)

	var total := _cooldown_for(skill)
	_cooldowns[slot] = total
	_cooldown_totals[slot] = total
	return true


func _physics_process(delta: float) -> void:
	for slot in _cooldowns.size():
		if _cooldowns[slot] <= 0.0:
			continue
		_cooldowns[slot] = maxf(0.0, _cooldowns[slot] - delta)
		if report_cooldowns:
			EventBus.skill_cooldown_changed.emit(slot, _cooldowns[slot], _cooldown_totals[slot])


func _cooldown_for(skill: SkillData) -> float:
	if skill.scales_with_attack_speed:
		return skill.cooldown / maxf(0.1, _stat(StatIds.ATTACK_SPEED))
	return skill.cooldown / (1.0 + _stat(StatIds.SKILL_HASTE))


func _stat(stat: StringName) -> float:
	return stats.get_stat(stat) if stats else 0.0


func _effect_layer() -> Node:
	var layer := get_tree().get_first_node_in_group(Groups.EFFECT_LAYER)
	return layer if layer else get_tree().current_scene
