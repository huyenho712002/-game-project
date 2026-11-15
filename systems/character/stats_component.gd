class_name StatsComponent
extends Node
## Giữ chỉ số gốc + các modifier theo NGUỒN (source).
## Nguồn quy ước:
##   &"equip:<slot>"    — EquipmentComponent
##   &"status:<id>"     — StatusComponent
##   &"upgrades"        — ProgressionSystem
## Mọi nơi đọc chỉ số đều gọi get_stat(StatIds.X).

signal stat_changed(stat: StringName, value: float)

var _base: Dictionary = {}
## source (StringName) -> Array[StatModifier]
var _modifiers: Dictionary = {}


func setup(base_stats: CharacterStats) -> void:
	_base = base_stats.to_dictionary()
	for stat: StringName in _base:
		stat_changed.emit(stat, get_stat(stat))


func get_stat(stat: StringName) -> float:
	var base: float = _base.get(stat, 0.0)
	var flat := 0.0
	var percent := 0.0
	for mods: Array in _modifiers.values():
		for mod: StatModifier in mods:
			if mod.stat == stat:
				flat += mod.flat
				percent += mod.percent
	return maxf(0.0, (base + flat) * (1.0 + percent))


## Thêm modifier vào nguồn (cộng dồn). Dùng cho nâng cấp.
func add_modifiers(source: StringName, mods: Array[StatModifier]) -> void:
	var list: Array = _modifiers.get(source, [])
	list.append_array(mods)
	_modifiers[source] = list
	_notify(mods)


## Thay toàn bộ modifier của nguồn. Dùng cho trang bị, hiệu ứng.
func set_modifiers(source: StringName, mods: Array[StatModifier]) -> void:
	var old: Array = _modifiers.get(source, [])
	_modifiers[source] = mods.duplicate()
	_notify(old + mods)


func remove_source(source: StringName) -> void:
	if not _modifiers.has(source):
		return
	var old: Array = _modifiers[source]
	_modifiers.erase(source)
	_notify(old)


func _notify(mods: Array) -> void:
	var touched := {}
	for mod: StatModifier in mods:
		touched[StringName(mod.stat)] = true
	for stat: StringName in touched:
		stat_changed.emit(stat, get_stat(stat))
