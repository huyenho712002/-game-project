class_name App
extends Node
## Gốc ứng dụng (main scene): chuyển giữa Menu chính và Trận đấu, giữ AudioSystem sống xuyên suốt.
## Nghe EventBus: play_requested, restart_requested, main_menu_requested, quit_requested.
## Không chứa luật chơi, không đổi get_tree().paused (Game tự trả về false khi bị gỡ).
##
## Chạy thử tự động: --smoke-test [--smoke-class=mage] [--smoke-arena=arena_03] [--smoke-wave=3]
##   -> hiện menu 1 frame (kiểm tra menu không lỗi) rồi vào trận luôn, không ghi file lưu.

const MAIN_MENU := preload("res://ui/main_menu/main_menu.tscn")
const GAME := preload("res://core/game/game.tscn")
const SMOKE_TEST := "res://tools/smoke_test.gd"
## Chỉnh thông số trực tiếp từ Obsidian (chỉ bản chạy thử trong thư mục project).
const LIVE_TUNING := "res://tools/live_tuning/live_tuning.gd"

@export var catalog: GameCatalog

var _current: Node
var _last_character: CharacterData
var _last_arena: ArenaData
var _first_wave := 0


func _ready() -> void:
	GameSettings.apply()
	EventBus.play_requested.connect(func(character: CharacterData, arena: ArenaData) -> void:
		_start_game.call_deferred(character, arena))
	EventBus.restart_requested.connect(func() -> void: _start_game.call_deferred(_last_character, _last_arena))
	EventBus.main_menu_requested.connect(func() -> void: _show_menu.call_deferred())
	EventBus.quit_requested.connect(func() -> void: get_tree().quit())
	for arg in OS.get_cmdline_user_args():
		if arg.begins_with("--smoke-menu-shot="):
			_menu_screenshot(arg.get_slice("=", 1))
			return
	if "--smoke-test" in OS.get_cmdline_user_args():
		_run_smoke_test()
	else:
		_start_live_tuning()
		_show_menu()


func _show_menu() -> void:
	var menu := MAIN_MENU.instantiate()
	menu.set(&"catalog", catalog)
	_swap(menu)
	EventBus.music_requested.emit(&"menu")


func _start_game(character: CharacterData, arena: ArenaData) -> void:
	_last_character = character
	_last_arena = arena
	var game := GAME.instantiate() as Game
	game.player_data = character
	game.arena_data = arena
	game.first_wave = _first_wave
	game.unlocks = catalog.unlocked_by(arena.id)
	game.catalog = catalog
	_swap(game)


func _swap(node: Node) -> void:
	if _current:
		remove_child(_current)
		_current.queue_free()
	_current = node
	add_child(node)


func _start_live_tuning() -> void:
	var script: GDScript = load(LIVE_TUNING)
	if not script.call(&"is_available"):
		return
	var live: Node = script.new()
	live.connect(&"applied", _on_live_tuning_applied)
	add_child(live)


## Note thông số vừa được áp dụng: đang trong trận → chơi lại trận đó với số mới; đang ở menu → dựng lại menu.
func _on_live_tuning_applied(changes: PackedStringArray, errors: PackedStringArray, _forced: bool) -> void:
	var text := ""
	if not errors.is_empty():
		text = "Thông số lỗi, chưa áp dụng: %s" % errors[0]
	elif not changes.is_empty():
		text = "Đã áp dụng: %s%s" % [changes[0], " (+%d)" % (changes.size() - 1) if changes.size() > 1 else ""]
	else:
		text = "Chơi lại với thông số hiện tại"
	if not errors.is_empty():
		EventBus.toast_requested.emit(text)
		return
	if _current is Game and _last_character and _last_arena:
		_start_game(_last_character, _last_arena)
		await get_tree().create_timer(0.4).timeout
		EventBus.toast_requested.emit(text)
	elif not changes.is_empty():
		_show_menu()


## Chụp ảnh màn chọn lớp + đấu trường rồi thoát (kiểm tra giao diện menu).
func _menu_screenshot(path: String) -> void:
	SaveGame.read_only = true
	_show_menu()
	await get_tree().create_timer(0.3).timeout
	_current.call(&"show_select")
	await get_tree().create_timer(0.5).timeout
	get_viewport().get_texture().get_image().save_png(path)
	get_tree().quit()


func _run_smoke_test() -> void:
	SaveGame.read_only = true
	var character := catalog.characters[0]
	var arena := catalog.arenas[0]
	for arg in OS.get_cmdline_user_args():
		var value := StringName(arg.get_slice("=", 1))
		if arg.begins_with("--smoke-class="):
			character = catalog.find_character(value)
		elif arg.begins_with("--smoke-arena="):
			arena = catalog.find_arena(value)
		elif arg.begins_with("--smoke-wave="):
			_first_wave = int(String(value)) - 1
	_show_menu()
	add_child(load(SMOKE_TEST).new())
	await get_tree().process_frame
	_start_game(character, arena)
