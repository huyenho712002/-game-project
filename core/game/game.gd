extends Node
## Game — scene gốc (main scene).
## Nhiệm vụ DUY NHẤT: lắp ráp hệ thống, tạo người chơi, quản lý pause / kết thúc / chơi lại.
## KHÔNG chứa luật chơi (sát thương, EXP, sinh quái...) — những thứ đó thuộc về từng System.
## Là nơi DUY NHẤT được đổi get_tree().paused.

const PLAYER_SCENE := preload("res://systems/character/player/player.tscn")

@export var player_data: CharacterData
@export var arena_data: ArenaData

@onready var _arena: Arena = $Arena

var _is_over := false


func _ready() -> void:
	EventBus.level_up.connect(_on_level_up)
	EventBus.upgrade_chosen.connect(_on_upgrade_chosen)
	EventBus.player_died.connect(_end_game.bind(false))
	EventBus.arena_cleared.connect(_end_game.bind(true))
	EventBus.restart_requested.connect(_restart)

	var first_wave := _apply_test_args()
	_arena.setup(arena_data)
	var player := PLAYER_SCENE.instantiate() as Player
	player.data = player_data
	_arena.add_entity(player, _arena.get_player_spawn_position())
	player.set_camera_limits(_arena.get_bounds())
	_arena.start(first_wave)
	EventBus.music_requested.emit(&"battle")

	if "--smoke-test" in OS.get_cmdline_user_args():
		add_child(load("res://tools/smoke_test.gd").new())


## Tham số thử nghiệm (chỉ dùng khi chạy lệnh): --smoke-class=mage --smoke-arena=arena_03 --smoke-wave=3
## Trả về đợt bắt đầu (0 = đợt đầu).
func _apply_test_args() -> int:
	var first_wave := 0
	for arg in OS.get_cmdline_user_args():
		var value := arg.get_slice("=", 1)
		if arg.begins_with("--smoke-class="):
			player_data = load("res://data/characters/%s.tres" % value)
		elif arg.begins_with("--smoke-arena="):
			arena_data = load("res://data/arenas/%s.tres" % value)
		elif arg.begins_with("--smoke-wave="):
			first_wave = value.to_int() - 1
	return first_wave


func _on_level_up(_new_level: int, _choices: Array) -> void:
	if not _is_over:
		get_tree().paused = true


func _on_upgrade_chosen(_upgrade: UpgradeData) -> void:
	if not _is_over:
		get_tree().paused = false


func _end_game(victory: bool) -> void:
	if _is_over:
		return
	_is_over = true
	get_tree().paused = true
	EventBus.game_ended.emit(victory)


func _restart() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()
