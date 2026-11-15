class_name SettingsPanel
extends PanelContainer
## Bảng cài đặt (dùng chung cho Menu chính và Menu tạm dừng): âm lượng, toàn màn hình, rung màn hình.
## Đọc/ghi qua GameSettings (core). Tạo nút bằng code. Nút "Quay lại" -> signal closed.

signal closed

const SLIDERS := [
	[GameSettings.MASTER_VOLUME, "Âm lượng chung"],
	[GameSettings.MUSIC_VOLUME, "Nhạc nền"],
	[GameSettings.SFX_VOLUME, "Hiệu ứng âm thanh"],
]
const TOGGLES := [
	[GameSettings.FULLSCREEN, "Toàn màn hình"],
	[GameSettings.SCREEN_SHAKE, "Rung màn hình"],
]

var _back: Button


func _ready() -> void:
	custom_minimum_size = Vector2(240, 0)
	var box := VBoxContainer.new()
	box.add_theme_constant_override("separation", 5)
	add_child(box)
	var title := Label.new()
	title.text = "CÀI ĐẶT"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	box.add_child(title)
	for entry: Array in SLIDERS:
		box.add_child(_slider_row(entry[0], entry[1]))
	for entry: Array in TOGGLES:
		box.add_child(_toggle(entry[0], entry[1]))
	_back = Button.new()
	_back.text = "Quay lại"
	_back.pressed.connect(func() -> void:
		EventBus.ui_sound_requested.emit()
		closed.emit())
	box.add_child(_back)


## Gọi khi mở bảng: đưa focus vào nút đầu để chơi bằng bàn phím.
func focus_first() -> void:
	if _back:
		_back.grab_focus()


func _slider_row(key: String, text: String) -> Control:
	var row := HBoxContainer.new()
	var label := Label.new()
	label.text = text
	label.custom_minimum_size = Vector2(110, 0)
	row.add_child(label)
	var slider := HSlider.new()
	slider.min_value = 0.0
	slider.max_value = 1.0
	slider.step = 0.05
	slider.value = float(GameSettings.get_value(key))
	slider.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	slider.custom_minimum_size = Vector2(110, 12)
	slider.value_changed.connect(func(v: float) -> void: GameSettings.set_value(key, v))
	row.add_child(slider)
	return row


func _toggle(key: String, text: String) -> CheckBox:
	var check := CheckBox.new()
	check.text = text
	check.button_pressed = bool(GameSettings.get_value(key))
	check.toggled.connect(func(on: bool) -> void:
		EventBus.ui_sound_requested.emit()
		GameSettings.set_value(key, on))
	return check
