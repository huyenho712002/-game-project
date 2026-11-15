class_name EquipmentComponent
extends Node
## Trang bị đang mặc, mỗi slot 1 món. Chỉ số được đẩy vào StatsComponent với nguồn &"equip:<slot>".

signal equipment_changed(slot: String, item: EquipmentData)

@export var stats: StatsComponent

## slot (String) -> EquipmentData
var equipped: Dictionary = {}


func equip(item: EquipmentData) -> void:
	if item == null:
		return
	equipped[item.slot] = item
	if stats:
		stats.set_modifiers(_source(item.slot), item.modifiers)
	equipment_changed.emit(item.slot, item)


func equip_all(items: Array[EquipmentData]) -> void:
	for item in items:
		equip(item)


func unequip(slot: String) -> void:
	if not equipped.has(slot):
		return
	equipped.erase(slot)
	if stats:
		stats.remove_source(_source(slot))
	equipment_changed.emit(slot, null)


func _source(slot: String) -> StringName:
	return StringName("equip:%s" % slot)
