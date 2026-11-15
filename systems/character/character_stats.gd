class_name CharacterStats
extends Resource
## Chỉ số GỐC của một nhân vật/quái (chưa tính trang bị, nâng cấp, hiệu ứng).
## Dùng chung cho Player (CharacterData) và quái (EnemyData).

@export var max_hp := 100.0
@export var move_speed := 80.0
@export var attack_power := 10.0
@export var armor := 0.0
@export var attack_speed := 1.0
@export var pickup_radius := 48.0
@export var skill_haste := 0.0


func to_dictionary() -> Dictionary:
	return {
		StatIds.MAX_HP: max_hp,
		StatIds.MOVE_SPEED: move_speed,
		StatIds.ATTACK_POWER: attack_power,
		StatIds.ARMOR: armor,
		StatIds.ATTACK_SPEED: attack_speed,
		StatIds.PICKUP_RADIUS: pickup_radius,
		StatIds.SKILL_HASTE: skill_haste,
	}
