class_name Game
extends Node
## Game — một trận đấu. App tạo, gán player_data / arena_data rồi add_child.
## Nhiệm vụ DUY NHẤT: lắp ráp hệ thống, tạo người chơi, quản lý pause / kết thúc / ghi kết quả.
## KHÔNG chứa luật chơi (sát thương, EXP, sinh quái...) — những thứ đó thuộc về từng System.
## Là nơi DUY NHẤT được đổi get_tree().paused. Tạm dừng theo "lý do": lên cấp, menu, hội thoại, kết thúc.
## Chiến lợi phẩm: đầu trận mặc bộ đồ mang theo (SaveGame.loadout); THẮNG → đồ nhặt được vào Kho đồ + lưu bộ đang mặc.
## THUA → mất đồ nhặt trong trận.

const PLAYER_SCENE := preload("res://systems/character/player/player.tscn")

const PAUSE_LEVEL_UP := &"level_up"
const PAUSE_MENU := &"menu"
const PAUSE_DIALOGUE := &"dialogue"
const PAUSE_OVER := &"over"

@export var player_data: CharacterData
@export var arena_data: ArenaData
## Đợt bắt đầu (0 = đợt đầu) — App gán khi chạy thử.
var first_wave := 0
## Tên đấu trường sẽ mở khoá khi thắng trận này — App gán.
var unlocks: Array[String] = []
## Tra trang bị theo id (Kho đồ) — App gán.
var catalog: GameCatalog

@onready var _arena: Arena = $Arena

var _pause_reasons := {}
var _elapsed := 0.0
var _kills := 0
var _level := 1
var _player: Player
## Trang bị nhặt được trong trận này.
var _collected: Array[EquipmentData] = []


func _ready() -> void:
	EventBus.level_up.connect(func(_l: int, _c: Array) -> void: _set_pause(PAUSE_LEVEL_UP, true))
	EventBus.upgrade_chosen.connect(func(_u: UpgradeData) -> void: _set_pause(PAUSE_LEVEL_UP, false))
	EventBus.dialogue_requested.connect(func(_id: StringName, _s: String, _l: PackedStringArray, _o: String) -> void:
		_set_pause(PAUSE_DIALOGUE, true))
	EventBus.dialogue_closed.connect(func(_id: StringName, _a: bool) -> void: _set_pause(PAUSE_DIALOGUE, false))
	EventBus.pause_toggle_requested.connect(_on_pause_toggle_requested)
	EventBus.player_died.connect(_end_game.bind(false))
	EventBus.arena_cleared.connect(_end_game.bind(true))
	EventBus.enemy_died.connect(func(_id: StringName, _p: Vector2, _e: int) -> void: _kills += 1)
	EventBus.exp_changed.connect(func(_c: int, _r: int, level: int) -> void: _level = level)
	EventBus.item_collected.connect(func(item: EquipmentData) -> void: _collected.append(item))

	_arena.setup(arena_data)
	var player := PLAYER_SCENE.instantiate() as Player
	player.data = player_data
	_arena.add_entity(player, _arena.get_player_spawn_position())
	_player = player
	_wear_loadout()
	player.set_camera_limits(_arena.get_camera_bounds())
	_arena.start(first_wave)
	EventBus.music_requested.emit(&"battle")


func _process(delta: float) -> void:
	if not get_tree().paused:
		_elapsed += delta


func _exit_tree() -> void:
	get_tree().paused = false


func _on_pause_toggle_requested() -> void:
	# Chỉ mở menu tạm dừng khi không bận việc khác (lên cấp, hội thoại, đã kết thúc).
	if _pause_reasons.has(PAUSE_MENU):
		_set_pause(PAUSE_MENU, false)
		EventBus.pause_menu_changed.emit(false)
	elif _pause_reasons.is_empty():
		_set_pause(PAUSE_MENU, true)
		EventBus.pause_menu_changed.emit(true)


func _set_pause(reason: StringName, on: bool) -> void:
	if on:
		_pause_reasons[reason] = true
	else:
		_pause_reasons.erase(reason)
	get_tree().paused = not _pause_reasons.is_empty()


func _end_game(victory: bool) -> void:
	if _pause_reasons.has(PAUSE_OVER):
		return
	if _pause_reasons.has(PAUSE_MENU):
		EventBus.pause_menu_changed.emit(false)
	_pause_reasons.clear()
	_set_pause(PAUSE_OVER, true)
	var loot := _keep_loot() if victory else PackedStringArray()
	var record := SaveGame.record_run(arena_data.id, victory, _elapsed, _kills)
	var summary := {
		"victory": victory,
		"seconds": _elapsed,
		"kills": _kills,
		"level": _level,
		"arena_name": arena_data.display_name,
		"newly_cleared": record["newly_cleared"],
		"new_best": record["new_best"],
		"unlocked": unlocks if record["newly_cleared"] else [],
		"loot": loot,
		"lost_loot": 0 if victory else _collected.size(),
	}
	EventBus.run_finished.emit(summary)
	EventBus.game_ended.emit(victory)


## Mặc bộ đồ mang theo từ các trận thắng trước (đè lên trang bị khởi đầu của lớp).
func _wear_loadout() -> void:
	if catalog == null:
		return
	var slots := SaveGame.loadout()
	for slot: String in slots:
		var item := catalog.find_item(StringName(slots[slot]))
		if item:
			_player.equipment.equip(item)


## Thắng: đồ nhặt được vào Kho đồ, bộ đang mặc thành bộ mang theo. Trả về tên các món mới nhặt.
func _keep_loot() -> PackedStringArray:
	var names := PackedStringArray()
	var ids := PackedStringArray()
	for item in _collected:
		if not String(item.id) in ids:
			ids.append(String(item.id))
			names.append(item.display_name)
	SaveGame.add_items(ids)
	if is_instance_valid(_player):
		var slots := {}
		for slot: String in _player.equipment.equipped:
			slots[slot] = String((_player.equipment.equipped[slot] as EquipmentData).id)
		SaveGame.set_loadout(slots)
	return names
