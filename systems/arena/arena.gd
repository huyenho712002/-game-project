class_name Arena
extends Node2D
## Đấu trường: sàn, tường bao, ánh sáng môi trường, lớp chứa nhân vật (y-sort) và hiệu ứng.
## Kích thước/sàn/màu lấy từ ArenaData — tường tự dựng theo kích thước.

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
		add_entity(node, placement.position)


func start(first_wave: int = 0) -> void:
	_spawner.start(first_wave)


## Thêm nhân vật/quái vào lớp y-sort.
func add_entity(node: Node2D, at: Vector2) -> void:
	node.position = at
	_entities.add_child(node)


func get_bounds() -> Rect2:
	return Rect2(Vector2.ZERO, Vector2(data.size))


func get_player_spawn_position() -> Vector2:
	return get_bounds().get_center()


func _build_walls() -> void:
	_walls.collision_layer = PhysicsLayers.WORLD
	_walls.collision_mask = 0
	var s := Vector2(data.size)
	var t := WALL_THICKNESS
	var rects := [
		Rect2(-t, -t, s.x + 2.0 * t, t),  # trên
		Rect2(-t, s.y, s.x + 2.0 * t, t), # dưới
		Rect2(-t, 0.0, t, s.y),           # trái
		Rect2(s.x, 0.0, t, s.y),          # phải
	]
	for rect: Rect2 in rects:
		var shape := RectangleShape2D.new()
		shape.size = rect.size
		var collider := CollisionShape2D.new()
		collider.shape = shape
		collider.position = rect.get_center()
		_walls.add_child(collider)


func _draw() -> void:
	if data:
		draw_rect(get_bounds().grow(3.0), BORDER_COLOR, false, 6.0)
