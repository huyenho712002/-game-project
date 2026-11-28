extends Control
## Menu chính: Chơi (chọn lớp + bản đồ) / Cài đặt / Thoát. Tạo nút bằng code.
## Bản đồ khoá vẫn bấm xem được (hiện điều kiện mở), chỉ nút "Vào trận" bị tắt.
## Chỉ phát EventBus (play_requested, quit_requested); đọc nội dung từ GameCatalog (dữ liệu)
## và tiến trình đã lưu từ SaveGame (core). App gán [member catalog] trước add_child.

const TITLE := "ĐẤU TRƯỜNG TRO TÀN"
const SUBTITLE := "Hạ quái, đánh boss, mang chiến lợi phẩm sang bản đồ tiếp theo"

var catalog: GameCatalog

var _main: VBoxContainer
var _select: VBoxContainer
var _settings: SettingsPanel
var _character_info: Label
var _arena_info: Label
var _start: Button
var _character: CharacterData
var _arena: ArenaData
var _first_main: Button


func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	var bg := ColorRect.new()
	bg.color = Color(0.04, 0.03, 0.06)
	bg.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(bg)
	var center := CenterContainer.new()
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(center)
	var root := VBoxContainer.new()
	root.add_theme_constant_override("separation", 10)
	center.add_child(root)
	root.add_child(_label(TITLE, 24, Color(1.0, 0.6, 0.3)))
	root.add_child(_label(SUBTITLE, 9, Color(0.7, 0.65, 0.8)))

	_main = _build_main()
	root.add_child(_main)
	_select = _build_select()
	_select.visible = false
	root.add_child(_select)
	_settings = SettingsPanel.new()
	_settings.visible = false
	_settings.closed.connect(_show_main)
	root.add_child(_settings)
	root.add_child(_label(_footer_text(), 8, Color(0.5, 0.46, 0.58)))
	_first_main.grab_focus()


func _build_main() -> VBoxContainer:
	var box := VBoxContainer.new()
	box.add_theme_constant_override("separation", 5)
	_first_main = _button(box, "Chơi", show_select)
	_button(box, "Cài đặt", _show_settings)
	_button(box, "Thoát", func() -> void: EventBus.quit_requested.emit())
	return box


func _build_select() -> VBoxContainer:
	var box := VBoxContainer.new()
	box.add_theme_constant_override("separation", 6)
	var columns := HBoxContainer.new()
	columns.add_theme_constant_override("separation", 12)
	box.add_child(columns)

	var left := VBoxContainer.new()
	left.custom_minimum_size = Vector2(200, 0)
	left.add_child(_label("LỚP NHÂN VẬT", 10, Color(0.85, 0.7, 1.0)))
	var class_group := ButtonGroup.new()
	for character in catalog.characters:
		var b := _button(left, character.display_name, _select_character.bind(character))
		b.toggle_mode = true
		b.button_group = class_group
	_character_info = _label("", 8, Color(0.8, 0.78, 0.85))
	_character_info.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_character_info.custom_minimum_size = Vector2(200, 44)
	left.add_child(_character_info)
	columns.add_child(left)

	var right := VBoxContainer.new()
	right.custom_minimum_size = Vector2(200, 0)
	right.add_child(_label("BẢN ĐỒ", 10, Color(0.85, 0.7, 1.0)))
	var arena_group := ButtonGroup.new()
	for i in catalog.arenas.size():
		var arena := catalog.arenas[i]
		var unlocked := catalog.is_arena_open(arena)
		var mark := "✓ " if SaveGame.is_arena_cleared(arena.id) else ("" if unlocked else "🔒 ")
		var b := _button(right, "%d. %s%s" % [i + 1, mark, arena.display_name], _select_arena.bind(arena))
		b.toggle_mode = true
		b.button_group = arena_group
		if not unlocked:
			b.modulate = Color(0.6, 0.58, 0.66)
	_arena_info = _label("", 8, Color(0.8, 0.78, 0.85))
	_arena_info.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_arena_info.custom_minimum_size = Vector2(200, 44)
	right.add_child(_arena_info)
	columns.add_child(right)

	var actions := HBoxContainer.new()
	actions.alignment = BoxContainer.ALIGNMENT_CENTER
	actions.add_theme_constant_override("separation", 10)
	_start = _button(actions, "Vào trận", _start_game)
	_button(actions, "Quay lại", _show_main)
	box.add_child(actions)
	return box


func _select_character(character: CharacterData) -> void:
	_character = character
	var s := character.base_stats
	_character_info.text = "%s\nMáu %d · Tốc %d · Công %d · Chí mạng %d%%%s" % [character.description, s.max_hp, s.move_speed,
		s.attack_power, roundi(s.crit_chance * 100.0), _loadout_text()]
	_refresh_start()


func _select_arena(arena: ArenaData) -> void:
	_arena = arena
	var best := SaveGame.best_time(arena.id)
	var record := "\nKỷ lục: %s" % _format_time(best) if best > 0.0 else ""
	var lock := catalog.lock_reason(arena)
	_arena_info.text = "%s\n%d đợt%s%s" % [arena.description, arena.waves.size(), record, ("\n🔒 " + lock) if lock != "" else ""]
	_refresh_start()


func _refresh_start() -> void:
	_start.disabled = _character == null or _arena == null or not catalog.is_arena_open(_arena)


## "Mang theo: ..." — bộ đồ giữ lại từ các trận thắng.
func _loadout_text() -> String:
	var names := PackedStringArray()
	var slots := SaveGame.loadout()
	for slot: String in slots:
		var item := catalog.find_item(StringName(slots[slot]))
		if item:
			names.append(item.display_name)
	return "" if names.is_empty() else "\nMang theo: " + ", ".join(names)


func _start_game() -> void:
	if _character and _arena:
		EventBus.play_requested.emit(_character, _arena)


func _show_main() -> void:
	_select.visible = false
	_settings.visible = false
	_main.visible = true
	_first_main.grab_focus()


## Mở màn chọn lớp + đấu trường (cũng dùng để chụp ảnh thử menu).
func show_select() -> void:
	_main.visible = false
	_select.visible = true
	_refresh_start()
	# Chọn sẵn lớp đầu + đấu trường mở khoá cuối cùng.
	var buttons := _select.find_children("*", "Button", true, false)
	if not buttons.is_empty():
		(buttons[0] as Button).grab_focus()
	if _character == null and not catalog.characters.is_empty():
		_select_character(catalog.characters[0])
		(buttons[0] as Button).button_pressed = true
	if _arena == null:
		for i in catalog.arenas.size():
			if catalog.is_arena_open(catalog.arenas[i]):
				_select_arena(catalog.arenas[i])
				(buttons[catalog.characters.size() + i] as Button).button_pressed = true


func _show_settings() -> void:
	_main.visible = false
	_settings.visible = true
	_settings.focus_first()


func _footer_text() -> String:
	var runs := int(SaveGame.get_value("stats", "runs", 0))
	var kills := int(SaveGame.get_value("stats", "kills", 0))
	return "WASD di chuyển · J/K/L/I kỹ năng · Shift lướt · F nói chuyện · Esc tạm dừng\nĐã chơi %d trận · hạ %d quái" % [runs, kills]


func _format_time(seconds: float) -> String:
	return "%d:%02d" % [int(seconds) / 60, int(seconds) % 60]


func _label(text: String, size: int, color: Color) -> Label:
	var label := Label.new()
	label.text = text
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.add_theme_font_size_override("font_size", size)
	label.add_theme_color_override("font_color", color)
	return label


func _button(parent: Node, text: String, action: Callable) -> Button:
	var button := Button.new()
	button.text = text
	button.custom_minimum_size = Vector2(140, 0)
	button.pressed.connect(func() -> void:
		EventBus.ui_sound_requested.emit()
		action.call())
	parent.add_child(button)
	return button
