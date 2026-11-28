extends Control
## Menu chính: Chơi (chọn lớp + bản đồ) / Cài đặt / Thoát. Tạo nút bằng code.
## Nền = hình bản đồ mới nhất đã mở (ArenaData.backdrop_scene, có cực quang/tuyết) — cỡ 960×540 = đúng khung hình.
## Bản đồ khoá vẫn bấm xem được (hiện điều kiện mở), chỉ nút "Vào trận" bị tắt.
## Chỉ phát EventBus (play_requested, quit_requested); đọc nội dung từ GameCatalog (dữ liệu)
## và tiến trình đã lưu từ SaveGame (core). App gán [member catalog] trước add_child.

const TITLE := "ĐẤU TRƯỜNG TRO TÀN"
const SUBTITLE := "Hạ quái, đánh boss, mang chiến lợi phẩm sang bản đồ tiếp theo"
const RUNE_STRIP := preload("res://assets/ui/norse/rune_strip.png")
const SMALL_FONT := preload("res://assets/fonts/tiny5.res")

var catalog: GameCatalog

var _main: Control
var _select: VBoxContainer
var _settings: SettingsPanel
var _subtitle: Label
var _character_info: Label
var _arena_info: Label
var _start: Button
var _character: CharacterData
var _arena: ArenaData
var _first_main: Button


func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_build_background()
	var center := CenterContainer.new()
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(center)
	var root := VBoxContainer.new()
	root.add_theme_constant_override("separation", 4)
	center.add_child(root)
	var title := _label(TITLE, 32)
	title.theme_type_variation = &"BigTitle"
	root.add_child(title)
	var strip := TextureRect.new()
	strip.texture = RUNE_STRIP
	strip.stretch_mode = TextureRect.STRETCH_KEEP_CENTERED
	root.add_child(strip)
	_subtitle = _label(SUBTITLE, 16, Color(0.78, 0.86, 0.95))
	root.add_child(_subtitle)

	_main = _build_main()
	root.add_child(_main)
	_select = _build_select()
	_select.visible = false
	root.add_child(_select)
	_settings = SettingsPanel.new()
	_settings.visible = false
	_settings.closed.connect(_show_main)
	root.add_child(_settings)
	var footer := _label(_footer_text(), 8, Color(0.62, 0.66, 0.74))
	footer.add_theme_font_override("font", SMALL_FONT)
	root.add_child(footer)
	_first_main.grab_focus()


## Nền: hình của bản đồ mở mới nhất (có hình vẽ sẵn) + lớp tối cho dễ đọc chữ.
func _build_background() -> void:
	var scene: PackedScene = null
	for arena in catalog.arenas:
		if arena.backdrop_scene and (scene == null or catalog.is_arena_open(arena)):
			scene = arena.backdrop_scene
	if scene:
		var backdrop := scene.instantiate() as Node2D
		backdrop.z_index = -300  # mọi lớp của hình nền (kể cả tiền cảnh) nằm dưới chữ/nút
		add_child(backdrop)
	else:
		var bg := ColorRect.new()
		bg.color = Color(0.03, 0.035, 0.06)
		bg.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
		add_child(bg)
	var shade := ColorRect.new()
	shade.color = Color(0.02, 0.03, 0.06, 0.42)
	shade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	shade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(shade)


func _build_main() -> Control:
	var wrap := CenterContainer.new()
	var panel := PanelContainer.new()
	wrap.add_child(panel)
	var box := VBoxContainer.new()
	box.add_theme_constant_override("separation", 4)
	panel.add_child(box)
	_first_main = _button(box, "Chơi", show_select, 170)
	_button(box, "Cài đặt", _show_settings, 170)
	_button(box, "Thoát", func() -> void: EventBus.quit_requested.emit(), 170)
	return wrap


func _build_select() -> VBoxContainer:
	var box := VBoxContainer.new()
	box.add_theme_constant_override("separation", 4)
	var columns := HBoxContainer.new()
	columns.add_theme_constant_override("separation", 6)
	box.add_child(columns)

	var left := _column(columns, "LỚP NHÂN VẬT")
	var grid := GridContainer.new()
	grid.columns = 2
	grid.add_theme_constant_override("h_separation", 4)
	grid.add_theme_constant_override("v_separation", 3)
	left.add_child(grid)
	var class_group := ButtonGroup.new()
	for character in catalog.characters:
		var b := _button(grid, character.display_name, _select_character.bind(character), 136)
		b.toggle_mode = true
		b.button_group = class_group
	_character_info = _info_label()
	left.add_child(_character_info)

	var right := _column(columns, "BẢN ĐỒ")
	var maps := VBoxContainer.new()
	maps.add_theme_constant_override("separation", 3)
	right.add_child(maps)
	var arena_group := ButtonGroup.new()
	for i in catalog.arenas.size():
		var arena := catalog.arenas[i]
		var unlocked := catalog.is_arena_open(arena)
		var mark := "✓ " if SaveGame.is_arena_cleared(arena.id) else ("" if unlocked else "🔒 ")
		var b := _button(maps, "%d. %s%s" % [i + 1, mark, arena.display_name], _select_arena.bind(arena), 276)
		b.toggle_mode = true
		b.button_group = arena_group
		if not unlocked:
			b.modulate = Color(0.62, 0.62, 0.7)
	_arena_info = _info_label()
	right.add_child(_arena_info)

	var actions := HBoxContainer.new()
	actions.alignment = BoxContainer.ALIGNMENT_CENTER
	actions.add_theme_constant_override("separation", 10)
	_start = _button(actions, "Vào trận", _start_game, 150)
	_button(actions, "Quay lại", _show_main, 150)
	box.add_child(actions)
	return box


## Một cột có khung + tiêu đề vàng.
func _column(parent: Node, title: String) -> VBoxContainer:
	var panel := PanelContainer.new()
	parent.add_child(panel)
	var col := VBoxContainer.new()
	col.add_theme_constant_override("separation", 3)
	panel.add_child(col)
	var header := _label(title, 16)
	header.theme_type_variation = &"TitleLabel"
	col.add_child(header)
	return col


func _info_label() -> Label:
	var label := _label("", 16, Color(0.86, 0.84, 0.8))
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label.custom_minimum_size = Vector2(276, 78)
	label.max_lines_visible = 5
	return label


func _select_character(character: CharacterData) -> void:
	_character = character
	var s := character.base_stats
	_character_info.text = "%s\nMáu %d · Tốc %d · Công %d · Chí mạng %d%%%s" % [character.description, s.max_hp, s.move_speed,
		s.attack_power, roundi(s.crit_chance * 100.0), _loadout_text()]
	_refresh_start()


func _select_arena(arena: ArenaData) -> void:
	_arena = arena
	var best := SaveGame.best_time(arena.id)
	var record := " · Kỷ lục %s" % _format_time(best) if best > 0.0 else ""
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
	_subtitle.visible = true
	_first_main.grab_focus()


## Mở màn chọn lớp + bản đồ (cũng dùng để chụp ảnh thử menu).
func show_select() -> void:
	_main.visible = false
	_subtitle.visible = false
	_select.visible = true
	_refresh_start()
	# Chọn sẵn lớp đầu + bản đồ mở khoá cuối cùng.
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
	return "WASD di chuyển · J đánh · K/L/I kỹ năng · Space nhảy · Shift lướt · F nói chuyện · Esc tạm dừng\nĐã chơi %d trận · hạ %d quái" % [runs, kills]


func _format_time(seconds: float) -> String:
	return "%d:%02d" % [int(seconds) / 60, int(seconds) % 60]


func _label(text: String, size: int, color: Color = Color(-1, 0, 0)) -> Label:
	var label := Label.new()
	label.text = text
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.add_theme_font_size_override("font_size", size)
	if color.r >= 0.0:
		label.add_theme_color_override("font_color", color)
	return label


func _button(parent: Node, text: String, action: Callable, width: float = 140.0) -> Button:
	var button := Button.new()
	button.text = text
	button.custom_minimum_size = Vector2(width, 0)
	button.pressed.connect(func() -> void:
		EventBus.ui_sound_requested.emit()
		action.call())
	parent.add_child(button)
	return button
