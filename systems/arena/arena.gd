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
## Màn cuộn ngang: mép trái camera đã đi tới (không lùi lại) + tâm màn hình đang khoá (-1 = không khoá).
var _scroll_left := 0.0
var _lock_center := -1.0
var _view_width := 960.0
var _limits := Rect2()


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
	_view_width = get_viewport_rect().size.x
	if data.scroll_stage and first_wave > 0 and first_wave < data.encounter_x.size():
		var player := get_tree().get_first_node_in_group(Groups.PLAYER) as Node2D
		if player:
			player.position.x = data.encounter_x[first_wave] - _view_width * 0.35
			_scroll_left = clampf(player.position.x - _view_width / 2.0, 0.0, data.size.x - _view_width)
	_spawner.start(first_wave)


## Màn cuộn ngang: khoá màn hình quanh [param center_x] (WaveSpawner gọi khi bắt đầu đợt).
func lock_screen(center_x: float) -> void:
	_lock_center = clampf(center_x, _view_width / 2.0, data.size.x - _view_width / 2.0)


## Mở khoá: được đi tiếp sang phải.
func unlock_screen() -> void:
	if _lock_center >= 0.0:
		_scroll_left = maxf(_scroll_left, _lock_center - _view_width / 2.0)
	_lock_center = -1.0


## Khung đang nhìn thấy (màn cuộn ngang) — quái sinh ngay ngoài mép khung này.
func get_view_rect() -> Rect2:
	if not data.scroll_stage:
		return get_camera_bounds()
	var left := _lock_center - _view_width / 2.0 if _lock_center >= 0.0 else _scroll_left
	return Rect2(left, 0.0, _view_width, data.size.y)


func _physics_process(_delta: float) -> void:
	if data == null or not data.scroll_stage:
		return
	var player := get_tree().get_first_node_in_group(Groups.PLAYER) as Node2D
	if player == null:
		return
	var max_left := data.size.x - _view_width
	_scroll_left = clampf(maxf(_scroll_left, player.position.x - _view_width / 2.0), 0.0, max_left)
	var left := _scroll_left
	var right := float(data.size.x)
	if _lock_center >= 0.0:
		left = _lock_center - _view_width / 2.0
		right = _lock_center + _view_width / 2.0
	var limits := Rect2(left, 0.0, right - left, data.size.y)
	if limits != _limits:
		_limits = limits
		if player.has_method(&"set_camera_limits"):
			player.call(&"set_camera_limits", limits, false)
	# không cho đi ra khỏi khung đang xem (trái: không lùi; phải: khi đang khoá)
	var margin := 24.0
	player.position.x = clampf(player.position.x, left + margin, (right if _lock_center >= 0.0 else left + _view_width) - margin)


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
	if data.scroll_stage:
		var b := get_bounds()
		return Vector2(b.position.x + 120.0, b.get_center().y)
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
