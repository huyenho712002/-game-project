class_name HealthComponent
extends Node
## Máu. Máu tối đa lấy từ StatsComponent (StatIds.MAX_HP).
## Khi max_hp tăng (trang bị/nâng cấp) thì máu hiện tại tăng theo phần chênh lệch.

signal health_changed(current: float, maximum: float)
signal damaged(amount: float)
signal died

@export var stats: StatsComponent

var current := 0.0
var maximum := 0.0
var is_dead := false


func _ready() -> void:
	if stats:
		stats.stat_changed.connect(_on_stat_changed)


func take_damage(amount: float) -> void:
	if is_dead or amount <= 0.0:
		return
	current = maxf(0.0, current - amount)
	damaged.emit(amount)
	health_changed.emit(current, maximum)
	if current <= 0.0:
		is_dead = true
		died.emit()


func heal(amount: float) -> void:
	if is_dead or amount <= 0.0:
		return
	current = minf(maximum, current + amount)
	health_changed.emit(current, maximum)


func _on_stat_changed(stat: StringName, value: float) -> void:
	if stat != StatIds.MAX_HP:
		return
	var difference := value - maximum
	maximum = value
	if difference > 0.0 and not is_dead:
		current += difference
	current = minf(current, maximum)
	health_changed.emit(current, maximum)
