class_name Pickup
extends Node2D
## Một vật phẩm nằm trên sàn. Người chơi vào tầm hút (StatIds.PICKUP_RADIUS) -> bay về -> nhặt.
## Khi nhặt: EXP -> EventBus.exp_collected | Máu -> HealthComponent.heal | Trang bị -> EquipmentComponent.equip
## PickupSpawner tạo và gọi setup() trước add_child.

enum Kind { EXP, HEAL, ITEM }

const KIND_NAMES := {Kind.EXP: &"exp", Kind.HEAL: &"heal", Kind.ITEM: &"item"}
const BOB_HEIGHT := 1.5

var kind := Kind.EXP
## EXP (int) hoặc lượng máu (float).
var amount := 0.0
var item: EquipmentData
var settings: PickupData

var _velocity := Vector2.ZERO
var _attracted := false
var _time := 0.0
var _sprite: Sprite2D


func setup(pickup_kind: Kind, value: float, texture: Texture2D, data: PickupData, equipment: EquipmentData = null) -> void:
	kind = pickup_kind
	amount = value
	item = equipment
	settings = data
	_sprite = Sprite2D.new()
	_sprite.texture = texture
	add_child(_sprite)
	_velocity = Vector2.RIGHT.rotated(randf() * TAU) * randf_range(0.4, 1.0) * data.pop_speed


func _ready() -> void:
	add_to_group(Groups.PICKUP)
	z_index = -1


## Bay về người chơi bất kể khoảng cách (cuối đợt quái).
func attract() -> void:
	_attracted = true


func _physics_process(delta: float) -> void:
	_time += delta
	if _sprite:
		_sprite.position.y = -3.0 + sin(_time * 4.0) * BOB_HEIGHT
	var player := get_tree().get_first_node_in_group(Groups.PLAYER) as Player
	if player == null:
		_velocity = _velocity.move_toward(Vector2.ZERO, settings.pop_speed * 2.0 * delta)
		global_position += _velocity * delta
		return
	var to_player := player.global_position - global_position
	var distance := to_player.length()
	if not _attracted and distance <= player.stats.get_stat(StatIds.PICKUP_RADIUS):
		_attracted = true
	if _attracted:
		_velocity = _velocity.move_toward(to_player.normalized() * settings.magnet_max_speed, settings.magnet_acceleration * delta)
	else:
		_velocity = _velocity.move_toward(Vector2.ZERO, settings.pop_speed * 2.0 * delta)
	global_position += _velocity * delta
	if distance <= settings.collect_distance:
		_collect(player)


func _collect(player: Player) -> void:
	match kind:
		Kind.EXP:
			EventBus.exp_collected.emit(int(amount))
		Kind.HEAL:
			player.health.heal(amount)
		Kind.ITEM:
			if item:
				player.equipment.equip(item)
				EventBus.item_collected.emit(item)
	EventBus.pickup_collected.emit(KIND_NAMES[kind], global_position)
	queue_free()
