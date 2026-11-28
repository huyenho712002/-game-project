extends Node
## Sét xa: vài giây một lần bầu trời và núi xa loé sáng 2 nhịp rồi tắt (tham số "lightning" của ambient.gdshader).
@export var min_interval := 8.0
@export var max_interval := 20.0
@export var brightness := 0.3
## Các Sprite2D dùng ambient.gdshader sẽ loé sáng.
@export var targets: Array[NodePath] = []

var _wait := 0.0
var _flash := 0.0
var _sprites: Array[Sprite2D] = []


func _ready() -> void:
	_wait = randf_range(min_interval, max_interval)
	for path in targets:
		var sprite := get_node_or_null(path) as Sprite2D
		if sprite and sprite.material is ShaderMaterial:
			_sprites.append(sprite)


func _process(delta: float) -> void:
	_wait -= delta
	if _wait <= 0.0:
		_flash = 1.0
		_wait = randf_range(min_interval, max_interval)
	_flash = maxf(0.0, _flash - delta * 2.5)
	var value := _flash * absf(sin(_flash * 9.0)) * brightness
	for sprite in _sprites:
		(sprite.material as ShaderMaterial).set_shader_parameter("lightning", value)
