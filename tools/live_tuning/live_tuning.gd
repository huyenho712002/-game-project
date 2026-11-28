extends Node
## CHỈNH THÔNG SỐ TRỰC TIẾP (chỉ khi chạy từ thư mục project, không có trong bản xuất).
## Theo dõi note Obsidian docs/Thông số/*.md: bạn sửa cột "Giá trị" rồi lưu (Ctrl+S) → vài giây sau game tự
## áp dụng vào dữ liệu (data/*.tres, như stats_sync --import) → phát [signal applied] → App chơi lại trận hiện tại.
## F5 trong game: áp dụng ngay + chơi lại (kể cả khi không có gì đổi).
## App tạo node này; không phải hệ thống gameplay.

## Áp dụng xong. [param changes]: các dòng "Nơi: cũ → mới"; [param errors]: lỗi trong note (chưa ghi gì).
signal applied(changes: PackedStringArray, errors: PackedStringArray, forced: bool)

const NOTES_DIR := "res://docs/Thông số"
const SYNC := preload("res://tools/stats_sync/stats_sync.gd")
## Bao lâu kiểm tra file 1 lần (giây).
const POLL := 0.5
## Note phải đứng yên bao lâu (giây) mới áp dụng — Obsidian lưu liên tục khi đang gõ.
const SETTLE := 1.2

var _stamp := 0
var _changed_at := -1.0
var _clock := 0.0
var _next_poll := 0.0


## Có bật được không: bản chạy thử (debug) và thấy thư mục note.
static func is_available() -> bool:
	return OS.is_debug_build() and DirAccess.dir_exists_absolute(ProjectSettings.globalize_path(NOTES_DIR))


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	_stamp = _notes_stamp()
	print("[LIVE] Đang theo dõi %s — sửa note rồi lưu để áp dụng, F5 để chơi lại ngay." % NOTES_DIR)


func _process(delta: float) -> void:
	_clock += delta
	if _clock < _next_poll:
		return
	_next_poll = _clock + POLL
	var stamp := _notes_stamp()
	if stamp != _stamp:
		_stamp = stamp
		_changed_at = _clock
	elif _changed_at >= 0.0 and _clock - _changed_at >= SETTLE:
		_changed_at = -1.0
		_apply(false)


func _unhandled_key_input(event: InputEvent) -> void:
	var key := event as InputEventKey
	if key and key.pressed and not key.echo and key.keycode == KEY_F5:
		get_viewport().set_input_as_handled()
		_apply(true)


func _apply(forced: bool) -> void:
	var sync: Node = SYNC.new()
	var result: Dictionary = sync.import_notes()
	sync.free()
	_stamp = _notes_stamp()  # import sinh lại note → không tự kích hoạt lần nữa
	var changes: PackedStringArray = result.changes
	var errors: PackedStringArray = result.errors
	for line in changes:
		print("[LIVE] ĐỔI  " + line)
	for line in errors:
		print("[LIVE] LỖI  " + line)
	if forced or not changes.is_empty() or not errors.is_empty():
		applied.emit(changes, errors, forced)


## "Dấu vân tay" của thư mục note: tổng thời điểm sửa + số file.
func _notes_stamp() -> int:
	var dir := ProjectSettings.globalize_path(NOTES_DIR)
	var stamp := 0
	for file in DirAccess.get_files_at(dir):
		if file.ends_with(".md"):
			stamp += int(FileAccess.get_modified_time(dir.path_join(file))) + 1
	return stamp
