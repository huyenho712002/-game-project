extends CanvasLayer
## Màn hình kết thúc (thắng/thua) + thống kê trận. Nghe EventBus.run_finished, game_ended.
## Phát restart_requested (nút Chơi lại / phím R) hoặc main_menu_requested.

@onready var _title: Label = %Title
@onready var _stats: Label = %Stats
@onready var _hint: Label = %Hint
@onready var _retry: Button = %Retry
@onready var _menu: Button = %Menu


func _ready() -> void:
	visible = false
	EventBus.run_finished.connect(_on_run_finished)
	EventBus.game_ended.connect(_on_game_ended)
	_retry.pressed.connect(_emit.bind(EventBus.restart_requested))
	_menu.pressed.connect(_emit.bind(EventBus.main_menu_requested))


func _on_run_finished(summary: Dictionary) -> void:
	var seconds := float(summary.get("seconds", 0.0))
	var lines: PackedStringArray = [
		"%s · %d:%02d · hạ %d quái · cấp %d" % [summary.get("arena_name", ""), int(seconds) / 60, int(seconds) % 60,
			int(summary.get("kills", 0)), int(summary.get("level", 1))],
	]
	if summary.get("new_best", false):
		lines.append("Kỷ lục mới!")
	if summary.get("newly_cleared", false):
		lines.append("Lần đầu chinh phục đấu trường này!")
	var loot: PackedStringArray = summary.get("loot", PackedStringArray())
	if not loot.is_empty():
		lines.append("Mang về Kho đồ: %s" % ", ".join(loot))
	if int(summary.get("lost_loot", 0)) > 0:
		lines.append("Mất %d món nhặt trong trận (chỉ giữ khi thắng)" % int(summary.get("lost_loot", 0)))
	for arena_name: String in summary.get("unlocked", []):
		lines.append("Mở khoá bản đồ: %s" % arena_name)
	_stats.text = "\n".join(lines)


func _on_game_ended(victory: bool) -> void:
	_title.text = "CHIẾN THẮNG!" if victory else "BẠN ĐÃ GỤC NGÃ"
	_title.modulate = Color(1, 0.85, 0.4) if victory else Color(1, 0.4, 0.4)
	_hint.text = "Nhấn %s để chơi lại" % GameInput.key_label(GameInput.RESTART)
	visible = true
	_retry.grab_focus()


func _unhandled_input(event: InputEvent) -> void:
	if visible and event.is_action_pressed(GameInput.RESTART):
		get_viewport().set_input_as_handled()
		_emit(EventBus.restart_requested)


func _emit(sig: Signal) -> void:
	EventBus.ui_sound_requested.emit()
	sig.emit()
