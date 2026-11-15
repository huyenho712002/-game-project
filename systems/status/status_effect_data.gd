class_name StatusEffectData
extends Resource
## Dữ liệu một hiệu ứng trạng thái (độc, chậm, choáng, buff...). File mẫu: data/status/*.tres
## Áp lại khi đang có => làm mới thời gian (không cộng dồn).

@export var id: StringName
@export var display_name := ""
@export var duration := 2.0

@export_group("Damage over time")
## 0 = không gây sát thương theo thời gian.
@export var tick_interval := 0.0
@export var damage_per_tick := 0.0

@export_group("Control")
## Không di chuyển, không ra đòn.
@export var stuns := false

@export_group("Stat modifiers")
@export var modifiers: Array[StatModifier] = []

@export_group("Visual")
## Màu nhuộm sprite khi đang bị hiệu ứng.
@export var tint := Color.WHITE
