class_name BossPhaseData
extends Resource
## Một pha của boss (BossBrain). Nằm trong EnemyData.phases, sắp xếp từ pha đầu tới pha cuối.

@export var display_name := ""
## Pha bắt đầu khi máu hiện tại / máu tối đa <= giá trị này (pha đầu = 1.0).
@export_range(0.0, 1.0) var hp_ratio := 1.0
## Nhân tốc độ chạy.
@export var move_speed_multiplier := 1.0
## Slot kỹ năng (index trong EnemyData.skills) boss được dùng ở pha này.
@export var skill_slots: Array[int] = [0]
## Giây giữa 2 lần ra chiêu.
@export var cast_interval := 2.5
## Gọi đệ tử (để trống = không gọi).
@export var summon: EnemyData
@export var summon_count := 0
@export var summon_interval := 8.0
## Màu nhuộm boss trong pha này.
@export var tint := Color.WHITE
