class_name ProgressionSystem
extends Node
## EXP & cấp độ trong một trận. Nghe nhặt ngọc EXP (EventBus.exp_collected) -> cộng EXP -> lên cấp -> đưa lựa chọn nâng cấp.
## Áp nâng cấp vào StatsComponent của Player với nguồn &"upgrades"; thẻ nâng cấp kỹ năng -> SkillCaster.add_skill_bonus.
## Nhiều cấp cùng lúc => đưa lựa chọn lần lượt từng cấp.

const UPGRADE_SOURCE := &"upgrades"

@export var data: ProgressionData

var level := 1
var current_exp := 0
var _pending_choices := 0
var _awaiting_choice := false
var _player: Player
## id nâng cấp -> số lần đã chọn trong trận (cho max_stacks).
var _picked := {}


func _ready() -> void:
	EventBus.player_spawned.connect(_on_player_spawned)
	EventBus.exp_collected.connect(_on_exp_collected)
	EventBus.upgrade_chosen.connect(_on_upgrade_chosen)
	_emit_exp.call_deferred()


func _on_player_spawned(player: Node2D) -> void:
	_player = player as Player


func _on_exp_collected(amount: int) -> void:
	current_exp += amount
	while current_exp >= data.exp_to_next_level(level):
		current_exp -= data.exp_to_next_level(level)
		level += 1
		_pending_choices += 1
	_emit_exp()
	if _pending_choices > 0 and not _awaiting_choice:
		_offer_choices()


func _offer_choices() -> void:
	_pending_choices -= 1
	_awaiting_choice = true
	var pool := data.upgrade_pool.filter(_is_available)
	pool.shuffle()
	EventBus.level_up.emit(level, pool.slice(0, data.choices_per_level))


func _on_upgrade_chosen(upgrade: UpgradeData) -> void:
	_awaiting_choice = false
	if upgrade and is_instance_valid(_player):
		_picked[upgrade.id] = int(_picked.get(upgrade.id, 0)) + 1
		_player.stats.add_modifiers(UPGRADE_SOURCE, upgrade.modifiers)
		if upgrade.skill_bonus and upgrade.required_skill:
			_player.caster.add_skill_bonus(upgrade.required_skill, upgrade.skill_bonus)
	if _pending_choices > 0:
		_offer_choices.call_deferred()


## Thẻ được đưa ra khi: chưa chọn đủ max_stacks lần, và người chơi có kỹ năng mà thẻ yêu cầu.
func _is_available(upgrade: UpgradeData) -> bool:
	if upgrade.max_stacks > 0 and int(_picked.get(upgrade.id, 0)) >= upgrade.max_stacks:
		return false
	if upgrade.required_skill:
		return is_instance_valid(_player) and _player.caster.has_skill(upgrade.required_skill)
	return true


func _emit_exp() -> void:
	EventBus.exp_changed.emit(current_exp, data.exp_to_next_level(level), level)
