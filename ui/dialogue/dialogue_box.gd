extends CanvasLayer
## Hộp hội thoại NPC. Nghe EventBus.dialogue_requested, phát dialogue_closed(npc_id, accepted).
## Chạy cả khi game tạm dừng. F / Enter / bấm chuột: sang trang. Trang cuối có câu hỏi -> 2 nút chọn.

@onready var _speaker: Label = %Speaker
@onready var _text: Label = %Text
@onready var _hint: Label = %Hint
@onready var _choices: HBoxContainer = %Choices
@onready var _accept: Button = %Accept
@onready var _decline: Button = %Decline

var _npc_id: StringName
var _pages: PackedStringArray = []
var _page := 0
var _offer := ""


func _ready() -> void:
	visible = false
	EventBus.dialogue_requested.connect(_on_dialogue_requested)
	# Hội thoại bị đóng từ nơi khác (vd smoke test) -> ẩn hộp.
	EventBus.dialogue_closed.connect(func(npc_id: StringName, _a: bool) -> void:
		if npc_id == _npc_id:
			visible = false)
	_accept.pressed.connect(_close.bind(true))
	_decline.pressed.connect(_close.bind(false))


func _on_dialogue_requested(npc_id: StringName, speaker: String, lines: PackedStringArray, offer_text: String) -> void:
	_npc_id = npc_id
	_pages = lines.duplicate()
	_offer = offer_text
	if _offer != "":
		_pages.append(_offer)
	if _pages.is_empty():
		_pages.append("...")
	_page = 0
	_speaker.text = speaker
	visible = true
	_show_page()


func _show_page() -> void:
	_text.text = _pages[_page]
	var is_offer := _offer != "" and _page == _pages.size() - 1
	_choices.visible = is_offer
	_hint.visible = not is_offer
	_hint.text = "[%s / Enter] tiếp" % GameInput.key_label(GameInput.INTERACT)
	if is_offer:
		_accept.grab_focus()


func _unhandled_input(event: InputEvent) -> void:
	if not visible or _choices.visible:
		return
	var advance := event.is_action_pressed(GameInput.INTERACT) or event.is_action_pressed(&"ui_accept")
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		advance = true
	if not advance:
		return
	get_viewport().set_input_as_handled()
	EventBus.ui_sound_requested.emit()
	if _page < _pages.size() - 1:
		_page += 1
		_show_page()
	else:
		_close(false)


func _close(accepted: bool) -> void:
	if not visible:
		return
	visible = false
	EventBus.ui_sound_requested.emit()
	EventBus.dialogue_closed.emit(_npc_id, accepted)
