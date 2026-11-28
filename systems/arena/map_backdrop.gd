class_name MapBackdrop
extends Node2D
## Hình nền bản đồ vẽ sẵn nhiều lớp (bầu trời, núi xa, phế tích, mặt đất, tiền cảnh) — ArenaData.backdrop_scene.
## Thị sai (parallax) ngang: lớp xa trôi theo camera một chút để có chiều sâu. Lớp mặt đất đứng yên (chân nhân vật khớp).
## Mỗi lớp con là Sprite2D; độ trôi đặt trong [member drift] theo tên node: 0 = đứng yên, 0.2 = trôi theo camera 20%,
## âm = trôi ngược (tiền cảnh, gần mắt hơn).

## Tên node con → độ trôi theo camera.
@export var drift := {}
## Toạ độ x của tâm bức tranh (camera ở đây thì các lớp nằm đúng chỗ vẽ).
@export var center_x := 480.0

var _base := {}


func _ready() -> void:
	for layer_name: String in drift:
		var node := get_node_or_null(layer_name) as Node2D
		if node:
			_base[node] = node.position.x


func _process(_delta: float) -> void:
	var camera := get_viewport().get_camera_2d()
	if camera == null:
		return
	var offset := camera.get_screen_center_position().x - center_x
	for node: Node2D in _base:
		node.position.x = _base[node] + offset * float(drift[String(node.name)])
