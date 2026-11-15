class_name ProgressionSystem
extends Node
## EXP & cấp độ trong một trận. Nghe quái chết -> cộng EXP -> lên cấp -> đưa lựa chọn nâng cấp.
## Áp nâng cấp vào StatsComponent của Player với nguồn &"upgrades".
## Nhiều cấp cùng lúc => đưa lựa chọn lần lượt từng cấp.

const UPGRADE_SOURCE := &"upgrades"

@export var data: ProgressionData

var level := 1
var current_exp := 0
var _pending_choices := 0
var _awaiting_choice := false
var _player: Player


func _ready() -> void:
	EventBus.player_spawned.connect(_on_player_spawned)
	EventBus.enemy_died.connect(_on_enemy_died)
	EventBus.upgrade_chosen.connect(_on_upgrade_chosen)
	_emit_exp.call_deferred()


func _on_player_spawned(player: Node2D) -> void:
	_player = player as Player


func _on_enemy_died(_enemy_id: StringName, _position: Vector2, exp_reward: int) -> void:
	current_exp += exp_reward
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
	var pool := data.upgrade_pool.duplicate()
	pool.shuffle()
	EventBus.level_up.emit(level, pool.slice(0, data.choices_per_level))


func _on_upgrade_chosen(upgrade: UpgradeData) -> void:
	_awaiting_choice = false
	if upgrade and is_instance_valid(_player):
		_player.stats.add_modifiers(UPGRADE_SOURCE, upgrade.modifiers)
	if _pending_choices > 0:
		_offer_choices.call_deferred()


func _emit_exp() -> void:
	EventBus.exp_changed.emit(current_exp, data.exp_to_next_level(level), level)
