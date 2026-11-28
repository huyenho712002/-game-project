extends Node
## GameInput — đăng ký toàn bộ phím điều khiển (autoload "GameInput").
##
## QUY TẮC:
## - Mọi input action khai báo DUY NHẤT ở đây.
## - Code khác dùng hằng số GameInput.ATTACK ... không viết chuỗi "attack" trực tiếp.
## - Theo dõi thiết bị ngắm gần nhất: bấm chuột -> ngắm theo chuột; bấm phím -> bắn theo hướng nhìn.

const MOVE_LEFT := &"move_left"
const MOVE_RIGHT := &"move_right"
const MOVE_UP := &"move_up"
const MOVE_DOWN := &"move_down"
const ATTACK := &"attack"
const SKILL_1 := &"skill_1"
const SKILL_2 := &"skill_2"
const SKILL_3 := &"skill_3"
const DASH := &"dash"
## Nhảy (màn cuộn ngang): bay qua đòn đánh dưới đất.
const JUMP := &"jump"
const INTERACT := &"interact"
const PAUSE := &"pause"
const RESTART := &"restart"

## Action kỹ năng theo slot (slot 0 = đòn cơ bản).
const SKILL_ACTIONS: Array[StringName] = [ATTACK, SKILL_1, SKILL_2, SKILL_3]

const _KEY_BINDINGS := {
	MOVE_LEFT: [KEY_A, KEY_LEFT],
	MOVE_RIGHT: [KEY_D, KEY_RIGHT],
	MOVE_UP: [KEY_W, KEY_UP],
	MOVE_DOWN: [KEY_S, KEY_DOWN],
	ATTACK: [KEY_J],
	SKILL_1: [KEY_K, KEY_Q],
	SKILL_2: [KEY_L, KEY_E],
	SKILL_3: [KEY_I, KEY_C],
	DASH: [KEY_SHIFT],
	JUMP: [KEY_SPACE],
	INTERACT: [KEY_F],
	PAUSE: [KEY_ESCAPE, KEY_P],
	RESTART: [KEY_R],
}

const _MOUSE_BINDINGS := {
	ATTACK: [MOUSE_BUTTON_LEFT],
	SKILL_1: [MOUSE_BUTTON_RIGHT],
}

var _mouse_aim := false


func _enter_tree() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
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


func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed:
		_mouse_aim = true
	elif event is InputEventKey and event.pressed:
		for action in SKILL_ACTIONS:
			if event.is_action(action):
				_mouse_aim = false
				return


## true = lần ra đòn gần nhất bằng chuột (ngắm theo chuột).
func is_mouse_aiming() -> bool:
	return _mouse_aim


## Tên phím đầu tiên của action, để hiện trên giao diện (ví dụ "K").
func key_label(action: StringName) -> String:
	var keys: Array = _KEY_BINDINGS.get(action, [])
	if keys.is_empty():
		return "?"
	return OS.get_keycode_string(keys[0])


func _bind(action: StringName, event: InputEvent) -> void:
	if not InputMap.has_action(action):
		InputMap.add_action(action)
	if not InputMap.action_has_event(action, event):
		InputMap.action_add_event(action, event)
