class_name SkillBar
extends HBoxContainer
## Thanh kỹ năng dưới màn hình: 1 ô cho mỗi slot kỹ năng + 1 ô lướt.
## HUD gọi build() khi nhận EventBus.player_skills_changed.

const DASH_ICON := preload("res://assets/sprites/icons/dash.png")

var _slots: Array[SkillSlot] = []
var _dash_slot: SkillSlot


func build(skills: Array) -> void:
	for child in get_children():
		child.queue_free()
	_slots.clear()
	for slot in skills.size():
		var skill := skills[slot] as SkillData
		var ui_slot := SkillSlot.new()
		var action: StringName = GameInput.SKILL_ACTIONS[slot] if slot < GameInput.SKILL_ACTIONS.size() else &""
		ui_slot.setup(skill.icon if skill else null, skill.display_name if skill else "", GameInput.key_label(action))
		add_child(ui_slot)
		_slots.append(ui_slot)
	_dash_slot = SkillSlot.new()
	_dash_slot.setup(DASH_ICON, "Lướt", GameInput.key_label(GameInput.DASH).left(3))
	add_child(_dash_slot)


func set_cooldown(slot: int, remaining: float, total: float) -> void:
	if slot >= 0 and slot < _slots.size():
		_slots[slot].set_cooldown(remaining, total)


func set_dash_cooldown(remaining: float, total: float) -> void:
	if _dash_slot:
		_dash_slot.set_cooldown(remaining, total)
