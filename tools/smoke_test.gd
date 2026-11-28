extends Node
## SMOKE TEST — chơi tự động để phát hiện lỗi runtime. Không dùng trong game thật.
## Chạy:
##   D:\Tools\Godot\Godot_v4.7.2-stable_win64.exe --headless --path . -- --smoke-test
## Bot: đi vòng tròn, đánh liên tục về phía quái gần nhất, tự chọn nâng cấp đầu tiên.
## In báo cáo rồi thoát sau 40 giây (hoặc khi game kết thúc).

## Đổi thời lượng: thêm --smoke-seconds=120 sau --smoke-test
## Thử lớp/đấu trường/đợt: --smoke-class=mage --smoke-arena=arena_03 --smoke-wave=3 ; bất tử: --smoke-god
## Chụp màn hình (KHÔNG dùng --headless): thêm --smoke-screenshot=D:/duong/dan/anh.png [--smoke-shot-at=14]
const DEFAULT_DURATION := 40.0
const SCREENSHOT_AT := 9.0
## Giây chụp ảnh (đổi bằng --smoke-shot-at=14).
var _shot_at := SCREENSHOT_AT

var _duration := DEFAULT_DURATION
var _screenshot_path := ""
var _elapsed := 0.0
var _kills := 0
var _level_ups := 0
var _damage_events := 0
var _crits := 0
var _waves := 0
var _pickups := 0
var _dashes := 0
var _reactions := 0
var _boss_phases := 0
var _items := 0
var _god := false
var _dialogues := 0
var _pause_opened := 0
var _did_npc := false
var _did_pause := 0
var _flow_step := 0
var _games_started := 0
var _result := "đang chạy"


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	for arg in OS.get_cmdline_user_args():
		if arg.begins_with("--smoke-seconds="):
			_duration = arg.get_slice("=", 1).to_float()
		elif arg.begins_with("--smoke-screenshot="):
			_screenshot_path = arg.get_slice("=", 1)
		elif arg.begins_with("--smoke-shot-at="):
			_shot_at = arg.get_slice("=", 1).to_float()
		elif arg == "--smoke-god":
			_god = true
	EventBus.enemy_died.connect(func(_id: StringName, _p: Vector2, _e: int) -> void: _kills += 1)
	EventBus.damage_taken.connect(func(_t: Node2D, _a: float, _p: Vector2, crit: bool) -> void:
		_damage_events += 1
		if crit:
			_crits += 1)
	EventBus.wave_started.connect(func(_n: int, _t: int) -> void: _waves += 1)
	EventBus.pickup_collected.connect(func(_k: StringName, _p: Vector2) -> void: _pickups += 1)
	EventBus.player_dashed.connect(func(_p: Vector2, _d: Vector2) -> void: _dashes += 1)
	EventBus.reaction_triggered.connect(func(_n: String, _p: Vector2, _c: Color) -> void: _reactions += 1)
	EventBus.boss_phase_changed.connect(func(i: int, n: String) -> void:
		_boss_phases += 1
		print("[SMOKE] boss pha %d: %s" % [i + 1, n]))
	EventBus.player_equipment_changed.connect(func(_s: String, n: String) -> void:
		if n != "":
			_items += 1)
	EventBus.level_up.connect(_on_level_up)
	EventBus.music_requested.connect(func(track: StringName) -> void:
		if track == &"battle":
			_games_started += 1)
	EventBus.dialogue_requested.connect(func(id: StringName, _s: String, _l: PackedStringArray, _o: String) -> void:
		_dialogues += 1
		EventBus.dialogue_closed.emit.call_deferred(id, true))
	EventBus.pause_menu_changed.connect(func(open: bool) -> void:
		if open:
			_pause_opened += 1)
	EventBus.game_ended.connect(_on_game_ended)
	print("[SMOKE] bắt đầu")


func _process(delta: float) -> void:
	_elapsed += delta
	_drive_bot()
	_test_ui()
	if _screenshot_path != "" and _elapsed >= _shot_at:
		get_viewport().get_texture().get_image().save_png(_screenshot_path)
		print("[SMOKE] đã chụp màn hình: ", _screenshot_path)
		_screenshot_path = ""
	if _elapsed >= _duration:
		_finish()


## Thử giao diện: nói chuyện với NPC đầu tiên (giây 3), mở + đóng menu tạm dừng (giây 6).
func _test_ui() -> void:
	if not _did_npc and _elapsed >= 3.0:
		_did_npc = true
		var npc := get_tree().get_first_node_in_group(Groups.NPC) as Npc
		if npc:
			npc.interact()
	if _did_pause == 0 and _elapsed >= 6.0 and not get_tree().paused:
		_did_pause = 1
		EventBus.pause_toggle_requested.emit()
	elif _did_pause == 1 and _elapsed >= 6.3:
		_did_pause = 2
		EventBus.pause_toggle_requested.emit()
	# Luồng chuyển cảnh: chơi lại (giây 8) -> về menu (giây 9) -> vào lại trận (giây 9.5).
	var flow := [8.0, 9.0, 9.5]
	if _flow_step < flow.size() and _elapsed >= flow[_flow_step]:
		match _flow_step:
			0: EventBus.restart_requested.emit()
			1: EventBus.main_menu_requested.emit()
			2: EventBus.restart_requested.emit()
		_flow_step += 1


func _drive_bot() -> void:
	var player := get_tree().get_first_node_in_group(Groups.PLAYER) as Player
	_release_all()
	if player == null or get_tree().paused:
		return
	if _god:
		player.hurtbox.grant_invincibility(1.0)
	var angle := _elapsed * 1.3
	var move := Vector2(cos(angle), sin(angle))
	if get_tree().get_nodes_in_group(Groups.ENEMY).is_empty():
		move = Vector2(1.0, sin(angle) * 0.5)  # màn cuộn ngang: không có quái → đi tiếp sang phải
	_press_toward(move)
	if fmod(_elapsed, 3.0) < 0.05:
		Input.action_press(GameInput.JUMP)
	# Chế độ headless không có chuột -> gọi thẳng SkillCaster, ngắm quái gần nhất.
	var target := _nearest_enemy(player.global_position)
	if target:
		var aim := target.global_position - player.global_position
		for slot in player.caster.slot_count():
			player.caster.try_cast(slot, aim)
	# Lướt mỗi ~2.5 giây (nhấn 1 frame).
	if fmod(_elapsed, 2.5) < 0.05:
		Input.action_press(GameInput.DASH)


func _press_toward(v: Vector2) -> void:
	if v.x < -0.3: Input.action_press(GameInput.MOVE_LEFT)
	if v.x > 0.3: Input.action_press(GameInput.MOVE_RIGHT)
	if v.y < -0.3: Input.action_press(GameInput.MOVE_UP)
	if v.y > 0.3: Input.action_press(GameInput.MOVE_DOWN)


func _release_all() -> void:
	for action: StringName in [GameInput.MOVE_LEFT, GameInput.MOVE_RIGHT, GameInput.MOVE_UP, GameInput.MOVE_DOWN, GameInput.DASH, GameInput.JUMP]:
		Input.action_release(action)


func _nearest_enemy(from: Vector2) -> Node2D:
	var best: Node2D = null
	var best_d := INF
	for enemy: Node2D in get_tree().get_nodes_in_group(Groups.ENEMY):
		var d := from.distance_squared_to(enemy.global_position)
		if d < best_d:
			best_d = d
			best = enemy
	return best


func _on_level_up(_level: int, choices: Array) -> void:
	_level_ups += 1
	EventBus.upgrade_chosen.emit.call_deferred(choices[0] if not choices.is_empty() else null)


func _on_game_ended(victory: bool) -> void:
	_result = "THẮNG" if victory else "THUA"
	_finish.call_deferred()


var _finishing := false


func _finish() -> void:
	if _finishing:
		return
	_finishing = true
	set_process(false)
	_release_all()
	print("[SMOKE] %.1fs | kết quả: %s | đợt: %d | giết: %d | lên cấp: %d | lượt trúng đòn: %d | chí mạng: %d | nhặt: %d | lướt: %d | phản ứng: %d | pha boss: %d | trang bị: %d | hội thoại: %d | tạm dừng: %d | số trận: %d" % [
		_elapsed, _result, _waves, _kills, _level_ups, _damage_events, _crits, _pickups, _dashes, _reactions, _boss_phases, _items, _dialogues, _pause_opened, _games_started])
	# Công cụ kiểm tra (không phải code game): đóng băng trận để không phát thêm âm thanh,
	# dừng hết âm và chờ AudioServer giải phóng trước khi thoát (tránh báo rò rỉ).
	get_tree().paused = true
	for node in get_tree().root.find_children("*", "AudioStreamPlayer", true, false):
		(node as AudioStreamPlayer).stop()
	await get_tree().create_timer(0.25, true, false, true).timeout
	get_tree().quit()
