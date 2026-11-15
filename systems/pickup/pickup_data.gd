class_name PickupData
extends Resource
## Thông số vật phẩm rơi (ngọc EXP, bình máu, rương trang bị). File: data/pickups/pickups.tres

@export_group("Hình ảnh")
@export var exp_texture: Texture2D
@export var big_exp_texture: Texture2D
@export var heal_texture: Texture2D
@export var item_texture: Texture2D

@export_group("Ngọc EXP")
## Ngọc lớn chứa bao nhiêu EXP (EXP thưởng được chia thành ngọc lớn + ngọc nhỏ 1 EXP).
@export var big_exp_value := 5
## Tối đa bao nhiêu viên rơi ra từ 1 quái (phần dư dồn vào viên cuối).
@export var max_orbs_per_enemy := 8

@export_group("Chuyển động")
## Tốc độ văng ra lúc rơi (px/s).
@export var pop_speed := 70.0
## Gia tốc bay về người chơi (px/s²).
@export var magnet_acceleration := 900.0
@export var magnet_max_speed := 420.0
## Chạm gần bao nhiêu (px) thì tính là nhặt.
@export var collect_distance := 8.0
