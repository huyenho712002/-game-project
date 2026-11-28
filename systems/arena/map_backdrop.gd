class_name MapBackdrop
extends Node2D
## Hình nền bản đồ vẽ sẵn nhiều lớp (bầu trời, núi xa, phế tích, mặt đất, tiền cảnh) — ArenaData.backdrop_scene.
## Thị sai (parallax) ngang: lớp xa trôi theo camera một chút để có chiều sâu. Lớp mặt đất đứng yên (chân nhân vật khớp).
## Mỗi lớp con là Sprite2D; độ trôi đặt trong [member drift] theo tên node: 0 = đứng yên, 0.2 = trôi theo camera 20%,
## âm = trôi ngược (tiền cảnh, gần mắt hơn).
## Màn cuộn ngang: lớp ảnh dùng region rộng [member tiles] ô (shader lặp ảnh kiểu soi gương: ảnh, ảnh lật, ảnh...);
## đèn trong node "Lights" (đặt theo ô đầu) được nhân ra cho từng ô, ô lẻ lật ngang.

## Tên node con → độ trôi theo camera.
@export var drift := {}
## Toạ độ x của tâm bức tranh (camera ở đây thì các lớp nằm đúng chỗ vẽ).
@export var center_x := 480.0
## Số ô ảnh nền nối nhau theo chiều ngang (1 = một màn hình).
@export var tiles := 1
## Bề rộng 1 ô ảnh (px) và vị trí x mép trái ô đầu.
@export var tile_width := 1200.0
@export var tile_origin := -120.0

var _base := {}


func _ready() -> void:
	_repeat_lights()
	for layer_name: String in drift:
		var node := get_node_or_null(layer_name) as Node2D
		if node:
			_base[node] = node.position.x


func _repeat_lights() -> void:
	var lights := get_node_or_null(^"Lights")
	if lights == null or tiles <= 1:
		return
	for light in lights.get_children():
		var local := (light as Node2D).position.x - tile_origin
		for k in range(1, tiles):
			var copy := light.duplicate() as Node2D
			var x := local if k % 2 == 0 else tile_width - local
			copy.position.x = tile_origin + k * tile_width + x
			lights.add_child(copy)


func _process(_delta: float) -> void:
	var camera := get_viewport().get_camera_2d()
	if camera == null:
		return
	var offset := camera.get_screen_center_position().x - center_x
	for node: Node2D in _base:
		node.position.x = _base[node] + offset * float(drift[String(node.name)])
