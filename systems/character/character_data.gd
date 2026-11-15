class_name CharacterData
extends Resource
## Dữ liệu một nhân vật người chơi (class). File mẫu: data/characters/*.tres

@export var id: StringName
@export var display_name := ""
## Mô tả ngắn hiện ở menu chọn lớp.
@export_multiline var description := ""
@export var sprite_frames: SpriteFrames
@export var base_stats: CharacterStats
## Gia tốc di chuyển (px/s²). Cao = phản hồi nhanh.
@export var acceleration := 1400.0
## Thời gian bất tử sau khi trúng đòn (giây).
@export var invincibility_time := 0.5

@export_group("Dash")
## Tốc độ khi lướt (px/s).
@export var dash_speed := 330.0
## Thời gian một lần lướt (giây).
@export var dash_duration := 0.16
## Hồi chiêu lướt (giây).
@export var dash_cooldown := 0.9
## Bất tử bao lâu kể từ lúc bắt đầu lướt (giây).
@export var dash_invincibility := 0.25

@export_group("Aim assist")
## Khi bắn bằng bàn phím: tự ngắm vào quái lệch tối đa bao nhiêu độ so với hướng nhìn.
@export var aim_assist_angle := 40.0
## Tầm tự ngắm (px). 0 = tắt.
@export var aim_assist_range := 240.0

@export_group("Skills")
## Đòn đánh cơ bản (slot 0).
@export var basic_attack: SkillData
## Kỹ năng slot 1, 2, ...
@export var skills: Array[SkillData] = []

@export_group("Equipment")
@export var starting_equipment: Array[EquipmentData] = []
