class_name EquipmentData
extends Resource
## Dữ liệu một món trang bị. File mẫu: data/equipment/*.tres

@export var id: StringName
@export var display_name := ""
@export_enum("weapon", "armor", "accessory") var slot: String = "weapon"
@export var modifiers: Array[StatModifier] = []
@export var icon: Texture2D
## (Dự kiến) Lớp sprite chồng lên nhân vật để đổi hình khi mặc đồ. Chưa dùng.
@export var overlay_frames: SpriteFrames
