class_name EnemyData
extends Resource
## Dữ liệu một loại quái. File mẫu: data/enemies/*.tres
## Kích thước khung (theo docs/04 Quy chuẩn đồ hoạ pixel.md):
##   small 24–32px | normal 32×40–40×48 | elite 48×56–64×64 | mini_boss 80–112 | boss 128–192

@export var id: StringName
@export var display_name := ""
@export_enum("small", "normal", "elite", "mini_boss", "boss") var tier: String = "small"
@export var base_stats: CharacterStats
@export var exp_reward := 1

@export_group("Visual")
@export var sprite_frames: SpriteFrames
## Dịch sprite lên để chân nằm ở gốc toạ độ (thường = -chiều cao khung / 2).
@export var sprite_offset := Vector2(0, -12)
## Nhuộm màu gốc (dùng để tạo biến thể từ cùng 1 sprite).
@export var tint := Color.WHITE
@export var shadow_scale := 1.0

@export_group("Body")
## Bán kính thân (va chạm với tường/quái khác).
@export var body_radius := 6.0
## Kích thước vùng nhận đòn.
@export var hurtbox_size := Vector2(16, 16)

@export_group("Contact damage")
@export var contact_damage := 5.0
@export var contact_knockback := 0.0
@export var contact_statuses: Array[StatusEffectData] = []

@export_group("AI")
## Scene "bộ não" (script kế thừa EnemyBrain). Để trống = ChaseBrain.
@export var brain_scene: PackedScene
## Khoảng cách bắt đầu đuổi người chơi.
@export var aggro_range := 2000.0
