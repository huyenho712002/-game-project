class_name GameFeelData
extends Resource
## Thông số "cảm giác đánh": rung màn hình + dừng hình (hit-stop). File: data/feel/game_feel.tres
## Rung: strength = px, duration = giây. Hit-stop: thời gian thực (giây) game chạy chậm.

@export_group("Người chơi trúng đòn")
@export var player_hurt_shake := 4.0
@export var player_hurt_shake_time := 0.25
@export var player_hurt_hitstop := 0.07

@export_group("Đánh trúng quái")
## Đòn từ mức sát thương này trở lên mới gây hit-stop + rung nhẹ.
@export var heavy_hit_damage := 18.0
@export var heavy_hit_hitstop := 0.035
@export var heavy_hit_shake := 1.5
@export var heavy_hit_shake_time := 0.1

@export_group("Quái chết")
@export var kill_shake := 1.2
@export var kill_shake_time := 0.12
## Quái tinh anh / boss chết.
@export var big_kill_shake := 6.0
@export var big_kill_shake_time := 0.5
@export var big_kill_hitstop := 0.15

@export_group("Khác")
## Tốc độ game khi đang hit-stop (0.05 = gần như đứng hình).
@export var hitstop_time_scale := 0.05
## Khoảng cách tối thiểu giữa 2 lần hit-stop (giây, thời gian thực) — tránh khựng liên tục.
@export var hitstop_min_interval := 0.12
@export var reaction_shake := 2.5
@export var reaction_shake_time := 0.18
@export var dash_shake := 0.8
@export var dash_shake_time := 0.08
## Mốc EXP thưởng coi là "quái lớn" (tinh anh/boss).
@export var big_kill_exp := 15
