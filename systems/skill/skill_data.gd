class_name SkillData
extends Resource
## Dữ liệu một kỹ năng (kể cả đòn đánh cơ bản). File mẫu: data/skills/*.tres
## Sát thương = base_damage + attack_power * power_ratio

@export var id: StringName
@export var display_name := ""
@export_multiline var description := ""
@export var icon: Texture2D
## Âm thanh khi ra chiêu (AudioSystem phát qua EventBus.skill_cast).
@export var cast_sound: AudioStream
## Scene thực thi kỹ năng. Script gốc phải kế thừa SkillEffect.
@export var effect_scene: PackedScene
@export var cooldown := 0.5
## true: hồi chiêu chia cho chỉ số attack_speed.
@export var scales_with_attack_speed := false

@export_group("Damage")
@export var base_damage := 0.0
@export var power_ratio := 1.0
@export var knockback := 0.0
@export var statuses: Array[StatusEffectData] = []

@export_group("Shape")
## Khoảng cách từ người dùng tới điểm xuất hiện.
@export var spawn_distance := 12.0
## Tốc độ bay (đạn).
@export var speed := 0.0
## Quãng đường tối đa (đạn).
@export var max_distance := 0.0
## Thời gian tồn tại (chém).
@export var lifetime := 0.2

@export_group("VFX — 4 giai đoạn")
## 1. Trước thi triển (tụ lực) — tại tay người dùng.
@export var cast_vfx: PackedScene
## 2. Trong thi triển: chính là effect_scene.
## 3. Khi va chạm nhân vật/kẻ địch.
@export var impact_vfx: PackedScene
## 4. Khi kết thúc, để lại tàn ảnh.
@export var end_vfx: PackedScene
