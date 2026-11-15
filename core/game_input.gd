extends Node
## GameInput — đăng ký toàn bộ phím điều khiển (autoload "GameInput").
##
## QUY TẮC:
## - Mọi input action khai báo DUY NHẤT ở đây.
## - Code khác dùng hằng số GameInput.ATTACK ... không viết chuỗi "attack" trực tiếp.

const MOVE_LEFT := &"move_left"
const MOVE_RIGHT := &"move_right"
const MOVE_UP := &"move_up"
const MOVE_DOWN := &"move_down"
const ATTACK := &"attack"
const SKILL_1 := &"skill_1"
const RESTART := &"restart"

const _KEY_BINDINGS := {
	MOVE_LEFT: [KEY_A, KEY_LEFT],
	MOVE_RIGHT: [KEY_D, KEY_RIGHT],
	MOVE_UP: [KEY_W, KEY_UP],
	MOVE_DOWN: [KEY_S, KEY_DOWN],
	ATTACK: [KEY_SPACE],
	SKILL_1: [KEY_Q],
	RESTART: [KEY_R],
}

const _MOUSE_BINDINGS := {
	ATTACK: [MOUSE_BUTTON_LEFT],
	SKILL_1: [MOUSE_BUTTON_RIGHT],
}


func _enter_tree() -> void:
	for action: StringName in _KEY_BINDINGS:
		for keycode: Key in _KEY_BINDINGS[action]:
			var event := InputEventKey.new()
			event.physical_keycode = keycode
			_bind(action, event)
	for action: StringName in _MOUSE_BINDINGS:
		for button: MouseButton in _MOUSE_BINDINGS[action]:
			var event := InputEventMouseButton.new()
			event.button_index = button
			_bind(action, event)


func _bind(action: StringName, event: InputEvent) -> void:
	if not InputMap.has_action(action):
		InputMap.add_action(action)
	if not InputMap.action_has_event(action, event):
		InputMap.action_add_event(action, event)
