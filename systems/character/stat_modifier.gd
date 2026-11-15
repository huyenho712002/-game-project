class_name StatModifier
extends Resource
## Một thay đổi chỉ số. Dùng chung cho: trang bị, nâng cấp, hiệu ứng trạng thái.
## Công thức cuối: (gốc + tổng flat) * (1 + tổng percent)

## Danh sách phải khớp với StatIds.
@export_enum("max_hp", "move_speed", "attack_power", "armor", "attack_speed", "pickup_radius", "skill_haste", "crit_chance", "crit_damage", "skill_size") var stat: String = "attack_power"
## Cộng thẳng. Ví dụ: +5 attack_power.
@export var flat := 0.0
## Phần trăm. 0.2 = +20%, -0.4 = -40%.
@export var percent := 0.0


func describe() -> String:
	var parts: PackedStringArray = []
	if not is_zero_approx(flat):
		parts.append("%+d %s" % [roundi(flat), stat])
	if not is_zero_approx(percent):
		parts.append("%+d%% %s" % [roundi(percent * 100.0), stat])
	return ", ".join(parts)
