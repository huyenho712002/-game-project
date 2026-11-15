class_name ProgressionData
extends Resource
## Đường cong EXP + kho nâng cấp. File mẫu: data/progression/*.tres
## EXP cần để lên cấp L = round(base_exp * exp_growth^(L-1))

@export var base_exp := 4
@export var exp_growth := 1.35
@export var choices_per_level := 3
@export var upgrade_pool: Array[UpgradeData] = []


func exp_to_next_level(level: int) -> int:
	return maxi(1, roundi(base_exp * pow(exp_growth, level - 1)))
