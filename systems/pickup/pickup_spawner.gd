class_name PickupSpawner
extends Node
## Sinh vật phẩm rơi dựa trên EventBus:
##   enemy_died      -> ngọc EXP (chia thành ngọc lớn/nhỏ)
##   heal_dropped    -> bình máu
##   equipment_dropped -> trang bị (hiện icon của món đồ; chưa có icon thì hiện rương)
##   wave_cleared    -> hút toàn bộ vật phẩm còn trên sàn về người chơi

@export var data: PickupData


func _ready() -> void:
	EventBus.enemy_died.connect(_on_enemy_died)
	EventBus.heal_dropped.connect(_on_heal_dropped)
	EventBus.equipment_dropped.connect(spawn_item)
	EventBus.wave_cleared.connect(_on_wave_cleared)


func _on_enemy_died(_id: StringName, at: Vector2, exp_reward: int) -> void:
	var remaining := exp_reward
	var orbs := 0
	while remaining > 0 and orbs < data.max_orbs_per_enemy:
		orbs += 1
		var value := data.big_exp_value if remaining >= data.big_exp_value else 1
		if orbs == data.max_orbs_per_enemy:
			value = remaining
		remaining -= value
		var texture := data.big_exp_texture if value >= data.big_exp_value else data.exp_texture
		_spawn(Pickup.Kind.EXP, value, texture, at)


func _on_heal_dropped(amount: float, at: Vector2) -> void:
	_spawn(Pickup.Kind.HEAL, amount, data.heal_texture, at)


func spawn_item(item: EquipmentData, at: Vector2) -> void:
	_spawn(Pickup.Kind.ITEM, 0.0, item.icon if item.icon else data.item_texture, at, item)


func _on_wave_cleared(_wave: int) -> void:
	for node in get_tree().get_nodes_in_group(Groups.PICKUP):
		(node as Pickup).attract()


func _spawn(kind: Pickup.Kind, value: float, texture: Texture2D, at: Vector2, item: EquipmentData = null) -> void:
	var pickup := Pickup.new()
	pickup.setup(kind, value, texture, data, item)
	pickup.position = at
	_layer().add_child(pickup)


func _layer() -> Node:
	var layer := get_tree().get_first_node_in_group(Groups.EFFECT_LAYER)
	return layer if layer else get_tree().current_scene
