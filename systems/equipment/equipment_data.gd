class_name EquipmentData
extends Resource
## Dữ liệu một món trang bị. File mẫu: data/equipment/*.tres

@export var id: StringName
@export var display_name := ""
@export_enum("weapon", "armor", "helmet", "accessory") var slot: String = "weapon"
@export_multiline var description := ""
@export var modifiers: Array[StatModifier] = []
@export var icon: Texture2D
## Lớp sprite chồng lên nhân vật khi mặc (EquipmentVisualComponent). Cùng bố cục sheet với nhân vật 32×48.
@export var overlay_frames: SpriteFrames
