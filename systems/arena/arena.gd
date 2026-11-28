class_name Arena
extends Node2D
## Đấu trường: sàn, tường bao, ánh sáng môi trường, lớp chứa nhân vật (y-sort) và hiệu ứng.
## Kích thước/sàn/màu lấy từ ArenaData — tường tự dựng theo kích thước.
## Bản đồ có hình nền vẽ sẵn (ArenaData.backdrop_scene): bỏ sàn lặp, tường bao quanh walk_area,
## camera đi trong cả bức tranh (get_camera_bounds), quái + người chơi ở trong vùng đi được (get_bounds).

const WALL_THICKNESS := 32.0
const BORDER_COLOR := Color(0.02, 0.015, 0.03)

@onready var _ambient: CanvasModulate = $CanvasModulate
@onready var _floor: Sprite2D = $Floor
@onready var _walls: StaticBody2D = $Walls
@onready var _entities: Node2D = $Entities
@onready var _effects: Node2D = $Effects
@onready var _spawner: WaveSpawner = $WaveSpawner

var data: ArenaData


func _ready() -> void:
	_effects.add_to_group(Groups.EFFECT_LAYER)


func setup(arena_data: ArenaData) -> void:
	data = arena_data
	_ambient.color = data.ambient_color
	if data.backdrop_scene:
		var backdrop := data.backdrop_scene.instantiate() as Node2D
		backdrop.modulate = data.scenery_tint
		add_child(backdrop)
		move_child(backdrop, _floor.get_index())
		_floor.visible = false
	else:
		_floor.texture = data.floor_texture
		_floor.region_rect = Rect2(Vector2.ZERO, Vector2(data.size))
	_build_walls()
	_spawner.setup(data, self)
	_spawn_props()
	queue_redraw()


func _spawn_props() -> void:
	for placement in data.props:
		if placement == null or placement.scene == null:
			continue
		var node := placement.scene.instantiate() as Node2D
		if placement.data and "data" in node:
			node.set(&"data", placement.data)
		node.modulate = data.scenery_tint
		add_entity(node, placement.position)


## 2.5D: ai có hàm công khai set_depth_scale(s) (Player, Enemy) được thu nhỏ dần khi đi lên phía xa.
func _process(_delta: float) -> void:
	if data == null or is_equal_approx(data.depth_scale_far, 1.0):
		return
	var b := get_bounds()
	for child in _entities.get_children():
		if child.has_method(&"set_depth_scale"):
			var t := clampf(inverse_lerp(b.position.y, b.end.y, (child as Node2D).position.y), 0.0, 1.0)
			child.call(&"set_depth_scale", lerpf(data.depth_scale_far, 1.0, t))


func start(first_wave: int = 0) -> void:
	_spawner.start(first_wave)


## Thêm nhân vật/quái vào lớp y-sort.
func add_entity(node: Node2D, at: Vector2) -> void:
	node.position = at
	_entities.add_child(node)
	if node.has_method(&"set_light_scale"):
		node.call(&"set_light_scale", data.player_light)


## Vùng đi được (người chơi, quái, vật phẩm).
func get_bounds() -> Rect2:
	if data.walk_area.has_area():
		return Rect2(data.walk_area)
	return Rect2(Vector2.ZERO, Vector2(data.size))


## Khung camera được đi (cả bức tranh nền).
func get_camera_bounds() -> Rect2:
	return Rect2(Vector2.ZERO, Vector2(data.size))


func get_player_spawn_position() -> Vector2:
	return get_bounds().get_center()


func _build_walls() -> void:
	_walls.collision_layer = PhysicsLayers.WORLD
	_walls.collision_mask = 0
	var b := get_bounds()
	var t := WALL_THICKNESS
	var rects := [
		Rect2(b.position.x - t, b.position.y - t, b.size.x + 2.0 * t, t),  # trên
		Rect2(b.position.x - t, b.end.y, b.size.x + 2.0 * t, t),           # dưới
		Rect2(b.position.x - t, b.position.y, t, b.size.y),                # trái
		Rect2(b.end.x, b.position.y, t, b.size.y),                         # phải
	]
	for rect: Rect2 in rects:
		var shape := RectangleShape2D.new()
		shape.size = rect.size
		var collider := CollisionShape2D.new()
		collider.shape = shape
		collider.position = rect.get_center()
		_walls.add_child(collider)


func _draw() -> void:
	if data and data.backdrop_scene == null:
		draw_rect(get_bounds().grow(3.0), BORDER_COLOR, false, 6.0)
