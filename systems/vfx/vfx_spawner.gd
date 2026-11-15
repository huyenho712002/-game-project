class_name VfxSpawner
extends Node
## Sinh hiệu ứng hình ảnh dựa trên EventBus. Không hệ thống nào tự instantiate VFX —
## tất cả gửi EventBus.vfx_requested, hoặc VfxSpawner tự nghe sự kiện gameplay.

const DAMAGE_NUMBER := preload("res://systems/vfx/damage_number/damage_number.tscn")
const DEATH_BURST := preload("res://systems/vfx/particles/death_burst.tscn")
const DASH_DUST := preload("res://systems/vfx/particles/dash_dust.tscn")

const PLAYER_DAMAGE_COLOR := Color(1.0, 0.35, 0.35)
const ENEMY_DAMAGE_COLOR := Color(1.0, 0.95, 0.8)
const CRIT_COLOR := Color(1.0, 0.8, 0.15)


func _ready() -> void:
	EventBus.vfx_requested.connect(spawn)
	EventBus.damage_taken.connect(_on_damage_taken)
	EventBus.enemy_died.connect(_on_enemy_died)
	EventBus.player_dashed.connect(_on_player_dashed)
	EventBus.reaction_triggered.connect(_on_reaction_triggered)


func spawn(scene: PackedScene, at: Vector2, angle: float = 0.0) -> Node2D:
	var node := scene.instantiate() as Node2D
	_layer().add_child(node)
	node.global_position = at
	node.rotation = angle
	return node


func _on_damage_taken(target: Node2D, amount: float, at: Vector2, is_critical: bool) -> void:
	var number := spawn(DAMAGE_NUMBER, at + Vector2(randf_range(-4, 4), -8)) as DamageNumber
	var is_player := is_instance_valid(target) and target.is_in_group(Groups.PLAYER)
	if is_critical:
		number.show_critical(amount, CRIT_COLOR)
	else:
		number.show_amount(amount, PLAYER_DAMAGE_COLOR if is_player else ENEMY_DAMAGE_COLOR)


func _on_enemy_died(_enemy_id: StringName, at: Vector2, _exp_reward: int) -> void:
	spawn(DEATH_BURST, at + Vector2(0, -8))


func _on_reaction_triggered(reaction_name: String, at: Vector2, color: Color) -> void:
	var text := spawn(DAMAGE_NUMBER, at + Vector2(0, -20)) as DamageNumber
	text.show_text(reaction_name + "!", color)


func _on_player_dashed(at: Vector2, direction: Vector2) -> void:
	spawn(DASH_DUST, at, direction.angle())


func _layer() -> Node:
	var layer := get_tree().get_first_node_in_group(Groups.EFFECT_LAYER)
	return layer if layer else get_tree().current_scene
