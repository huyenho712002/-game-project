class_name EquipmentVisualComponent
extends Node
## Lớp hình trang bị chồng lên nhân vật (EquipmentData.overlay_frames).
## Mỗi slot = 1 AnimatedSprite2D con của sprite chính; mỗi frame đồng bộ animation/khung/lật với sprite chính.
## Overlay vẽ theo cùng bố cục sheet với nhân vật (xem tools/placeholder_art/equipment.gd).

## Thứ tự vẽ (sau = đè lên trên).
const SLOT_ORDER := ["accessory", "armor", "helmet", "weapon"]

@export var sprite: AnimatedSprite2D
@export var equipment: EquipmentComponent

## slot -> AnimatedSprite2D
var _layers: Dictionary = {}


func _ready() -> void:
	equipment.equipment_changed.connect(_on_equipment_changed)
	for slot: String in equipment.equipped:
		_on_equipment_changed(slot, equipment.equipped[slot])


func _on_equipment_changed(slot: String, item: EquipmentData) -> void:
	if _layers.has(slot):
		(_layers[slot] as Node).queue_free()
		_layers.erase(slot)
	if item == null or item.overlay_frames == null:
		return
	var layer := AnimatedSprite2D.new()
	layer.sprite_frames = item.overlay_frames
	layer.z_index = SLOT_ORDER.find(slot) + 1
	layer.z_as_relative = true
	sprite.add_child(layer)
	_layers[slot] = layer
	_sync(layer)


func _process(_delta: float) -> void:
	for layer: AnimatedSprite2D in _layers.values():
		_sync(layer)


func _sync(layer: AnimatedSprite2D) -> void:
	var anim := sprite.animation
	if not layer.sprite_frames.has_animation(anim):
		layer.visible = false
		return
	layer.visible = true
	if layer.animation != anim:
		layer.animation = anim
	layer.frame = mini(sprite.frame, layer.sprite_frames.get_frame_count(anim) - 1)
	layer.flip_h = sprite.flip_h
