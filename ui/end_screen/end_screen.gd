extends CanvasLayer
## Màn hình kết thúc (thắng/thua). Nghe EventBus.game_ended, phát EventBus.restart_requested.

@onready var _title: Label = %Title
@onready var _hint: Label = %Hint


func _ready() -> void:
	visible = false
	EventBus.game_ended.connect(_on_game_ended)


func _on_game_ended(victory: bool) -> void:
	_title.text = "CHIẾN THẮNG!" if victory else "BẠN ĐÃ GỤC NGÃ"
	_title.modulate = Color(1, 0.85, 0.4) if victory else Color(1, 0.4, 0.4)
	_hint.text = "Nhấn R để chơi lại"
	visible = true


func _unhandled_input(event: InputEvent) -> void:
	if visible and event.is_action_pressed(GameInput.RESTART):
		get_viewport().set_input_as_handled()
		EventBus.restart_requested.emit()
