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
## Tỉ lệ chí mạng (0.1 = 10%). Quái để 0.
@export var crit_chance := 0.0
## Hệ số sát thương chí mạng (1.5 = 150%).
@export var crit_damage := 1.5
## Cỡ kỹ năng (0.4 = to hơn 40%). Thường 0, tăng nhờ biến hình / nâng cấp.
@export var skill_size := 0.0


func to_dictionary() -> Dictionary:
	return {
		StatIds.MAX_HP: max_hp,
		StatIds.MOVE_SPEED: move_speed,
		StatIds.ATTACK_POWER: attack_power,
		StatIds.ARMOR: armor,
		StatIds.ATTACK_SPEED: attack_speed,
		StatIds.PICKUP_RADIUS: pickup_radius,
		StatIds.SKILL_HASTE: skill_haste,
		StatIds.CRIT_CHANCE: crit_chance,
		StatIds.CRIT_DAMAGE: crit_damage,
		StatIds.SKILL_SIZE: skill_size,
	}
