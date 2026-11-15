class_name UpgradeData
extends Resource
## Một lựa chọn nâng cấp khi lên cấp giữa trận. File mẫu: data/upgrades/*.tres
## Chọn nhiều lần thì cộng dồn.

@export var id: StringName
@export var display_name := ""
@export_multiline var description := ""
@export var icon: Texture2D
@export var modifiers: Array[StatModifier] = []
