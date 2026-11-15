class_name SoundBank
extends Resource
## Bảng âm thanh: sự kiện game -> file âm thanh. File: data/audio/sound_bank.tres
## Âm thanh ra chiêu nằm trong từng SkillData (cast_sound), không nằm ở đây.

@export_group("Nhạc nền")
@export var menu_music: AudioStream
@export var battle_music: AudioStream
@export var boss_music: AudioStream
@export_range(0.0, 1.0) var music_volume := 0.55

@export_group("Chiến đấu")
@export var hit: AudioStream
@export var player_hurt: AudioStream
@export var enemy_death: AudioStream
@export var dash: AudioStream
@export var reaction: AudioStream
@export var explosion: AudioStream
@export var boss_roar: AudioStream

@export_group("Tiến trình")
@export var level_up: AudioStream
@export var pickup_exp: AudioStream
@export var pickup_heal: AudioStream
@export var pickup_item: AudioStream
@export var wave_start: AudioStream
@export var victory: AudioStream
@export var defeat: AudioStream

@export_group("Giao diện")
@export var ui_click: AudioStream

@export_group("Giới hạn")
## Cùng 1 âm thanh không phát lại trong khoảng này (giây) — tránh ồn khi đánh trúng nhiều quái.
@export var repeat_cooldown := 0.05
## Số âm thanh hiệu ứng phát cùng lúc tối đa.
@export var max_voices := 16
