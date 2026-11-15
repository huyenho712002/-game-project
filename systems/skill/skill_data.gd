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
## Nguyên tố — kết hợp với hiệu ứng trên mục tiêu tạo phản ứng (data/combat/reactions.tres).
@export_enum("none", "fire", "ice", "lightning") var element: String = "none"

@export_group("Shape")
## Khoảng cách từ người dùng tới điểm xuất hiện.
@export var spawn_distance := 12.0
## Tốc độ bay (đạn).
@export var speed := 0.0
## Quãng đường tối đa (đạn).
@export var max_distance := 0.0
## Thời gian tồn tại (chém).
@export var lifetime := 0.2
## Số đạn/đòn mỗi lần dùng (bắn hình quạt).
@export var projectile_count := 1
## Góc quạt (độ). >= 360 = toả đều vòng tròn.
@export var spread_degrees := 0.0
## Đạn xuyên qua bao nhiêu mục tiêu trước khi nổ.
@export var pierce := 0
## Bán kính vùng (nổ vùng).
@export var radius := 0.0
## Vòng báo hiệu trước khi nổ (giây). 0 = nổ ngay.
@export var telegraph_time := 0.0
## true: nổ vùng tại điểm mục tiêu (quái nhắm người chơi) thay vì trước mặt.
@export var at_target := false
## Sét chuỗi: số lần nhảy thêm + tầm nhảy (px).
@export var chain_count := 0
@export var chain_range := 0.0
## Ảnh thay thế cho effect_scene (vd chém lửa dùng ảnh khác chém thường). Để trống = ảnh mặc định của scene.
@export var effect_texture: Texture2D
@export var effect_scale := 1.0

@export_group("Follow-up")
## Kỹ năng phát sinh khi đòn kết thúc (vd: cầu lửa nổ vùng). Dùng chỉ số của người thi triển.
@export var followup_skill: SkillData

@export_group("VFX — 4 giai đoạn")
## 1. Trước thi triển (tụ lực) — tại tay người dùng.
@export var cast_vfx: PackedScene
## 2. Trong thi triển: chính là effect_scene.
## 3. Khi va chạm nhân vật/kẻ địch.
@export var impact_vfx: PackedScene
## 4. Khi kết thúc, để lại tàn ảnh.
@export var end_vfx: PackedScene
