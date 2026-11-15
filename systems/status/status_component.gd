class_name StatusComponent
extends Node
## Quản lý hiệu ứng trạng thái đang có trên một nhân vật/quái.
## - Chỉ số: đẩy modifier vào StatsComponent với nguồn &"status:<id>"
## - Sát thương theo thời gian: gọi HealthComponent.take_damage
## - Hình ảnh: KHÔNG tự đổi màu — VisualFeedbackComponent (VFX) nghe signal rồi đổi.

signal status_added(data: StatusEffectData)
signal status_removed(data: StatusEffectData)

@export var stats: StatsComponent
@export var health: HealthComponent

## id -> { "data": StatusEffectData, "remaining": float, "tick": float }
var _active: Dictionary = {}


func apply(data: StatusEffectData) -> void:
	if data == null or (health and health.is_dead):
		return
	if _active.has(data.id):
		_active[data.id]["remaining"] = data.duration
		return
	_active[data.id] = {"data": data, "remaining": data.duration, "tick": data.tick_interval}
	if stats and not data.modifiers.is_empty():
		stats.set_modifiers(_source(data), data.modifiers)
	status_added.emit(data)


func has_status(id: StringName) -> bool:
	return _active.has(id)


func is_stunned() -> bool:
	for entry: Dictionary in _active.values():
		if (entry["data"] as StatusEffectData).stuns:
			return true
	return false


## Màu của hiệu ứng được gắn gần nhất (trắng nếu không có).
func get_tint() -> Color:
	var tint := Color.WHITE
	for entry: Dictionary in _active.values():
		tint = (entry["data"] as StatusEffectData).tint
	return tint


## Gỡ hiệu ứng [param id] nếu đang có (phản ứng nguyên tố "tiêu thụ" hiệu ứng).
func remove(id: StringName) -> void:
	if _active.has(id):
		_remove(id)


func clear_all() -> void:
	for id: StringName in _active.keys():
		_remove(id)


func _physics_process(delta: float) -> void:
	for id: StringName in _active.keys():
		var entry: Dictionary = _active[id]
		var data: StatusEffectData = entry["data"]
		entry["remaining"] -= delta
		if data.tick_interval > 0.0:
			entry["tick"] -= delta
			if entry["tick"] <= 0.0:
				entry["tick"] += data.tick_interval
				_deal_tick_damage(data)
		if entry["remaining"] <= 0.0 and _active.has(id):
			_remove(id)


func _deal_tick_damage(data: StatusEffectData) -> void:
	if health == null or health.is_dead:
		return
	health.take_damage(data.damage_per_tick)
	var owner_node := get_parent() as Node2D
	if owner_node:
		EventBus.damage_taken.emit(owner_node, data.damage_per_tick, owner_node.global_position, false)


func _remove(id: StringName) -> void:
	var data: StatusEffectData = _active[id]["data"]
	_active.erase(id)
	if stats:
		stats.remove_source(_source(data))
	status_removed.emit(data)


func _source(data: StatusEffectData) -> StringName:
	return StringName("status:%s" % data.id)
