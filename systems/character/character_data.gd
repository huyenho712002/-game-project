class_name CharacterData
extends Resource
## Dữ liệu một nhân vật người chơi (class). File mẫu: data/characters/*.tres

@export var id: StringName
@export var display_name := ""
@export var sprite_frames: SpriteFrames
@export var base_stats: CharacterStats
## Gia tốc di chuyển (px/s²). Cao = phản hồi nhanh.
@export var acceleration := 1400.0
## Thời gian bất tử sau khi trúng đòn (giây).
@export var invincibility_time := 0.5

@export_group("Skills")
## Đòn đánh cơ bản (slot 0).
@export var basic_attack: SkillData
## Kỹ năng slot 1, 2, ...
@export var skills: Array[SkillData] = []

@export_group("Equipment")
@export var starting_equipment: Array[EquipmentData] = []
