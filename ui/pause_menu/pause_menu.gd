extends CanvasLayer
## Menu tạm dừng. Esc/P -> EventBus.pause_toggle_requested (Game quyết định có dừng được không),
## Game trả lời bằng pause_menu_changed(open). Nút: Tiếp tục, Cài đặt, Chơi lại, Về menu chính.
## Chạy cả khi game tạm dừng. Tạo nút bằng code.

var _menu: VBoxContainer
var _settings: SettingsPanel
var _first_button: Button


func _ready() -> void:
	visible = false
	EventBus.pause_menu_changed.connect(_on_pause_menu_changed)
	var dim := ColorRect.new()
	dim.color = Color(0, 0, 0, 0.55)
	dim.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(dim)
	var center := CenterContainer.new()
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(center)
	var panel := PanelContainer.new()
	center.add_child(panel)
	_menu = VBoxContainer.new()
	_menu.add_theme_constant_override("separation", 5)
	panel.add_child(_menu)
	var title := Label.new()
	title.text = "TẠM DỪNG"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.theme_type_variation = &"BigTitle"
	title.add_theme_font_size_override("font_size", 24)
	_menu.add_child(title)
	_first_button = _button("Tiếp tục", func() -> void: EventBus.pause_toggle_requested.emit())
	_button("Cài đặt", _open_settings)
	_button("Chơi lại", func() -> void: EventBus.restart_requested.emit())
	_button("Về menu chính", func() -> void: EventBus.main_menu_requested.emit())
	_settings = SettingsPanel.new()
	_settings.visible = false
	_settings.closed.connect(_close_settings)
	center.add_child(_settings)


func _unhandled_input(event: InputEvent) -> void:
	if not event.is_action_pressed(GameInput.PAUSE):
		return
	get_viewport().set_input_as_handled()
	if _settings.visible:
		_close_settings()
	else:
		EventBus.pause_toggle_requested.emit()


func _on_pause_menu_changed(open: bool) -> void:
	visible = open
	_close_settings()
	if open:
		_first_button.grab_focus()


func _open_settings() -> void:
	_menu.get_parent().visible = false
	_settings.visible = true
	_settings.focus_first()


func _close_settings() -> void:
	_settings.visible = false
	_menu.get_parent().visible = true
	if visible:
		_first_button.grab_focus()


func _button(text: String, action: Callable) -> Button:
	var button := Button.new()
	button.text = text
	button.custom_minimum_size = Vector2(140, 0)
	button.pressed.connect(func() -> void:
		EventBus.ui_sound_requested.emit()
		action.call())
	_menu.add_child(button)
	return button
