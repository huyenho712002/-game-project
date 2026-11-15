class_name DamageCalculator
extends RefCounted
## Công thức sát thương — NƠI DUY NHẤT tính sát thương cuối cùng.
## Sát thương cuối = max(MIN_DAMAGE, round(thô × hệ số phản ứng × hệ số chí mạng − giáp))
## Chí mạng: tung xúc xắc theo DamageInfo.crit_chance, trúng thì nhân crit_damage.
## Phản ứng nguyên tố: data/combat/reactions.tres (xem ReactionData).

const MIN_DAMAGE := 1.0
const REACTIONS: ReactionTable = preload("res://data/combat/reactions.tres")


static func final_damage(raw_amount: float, armor: float, multiplier: float = 1.0) -> float:
	return maxf(MIN_DAMAGE, roundf(raw_amount * multiplier - armor))


## Phản ứng xảy ra khi đòn [param element] trúng mục tiêu có [param status] (null = không có).
static func find_reaction(element: StringName, status: StatusComponent) -> ReactionData:
	return REACTIONS.find(element, status)


## Tung xúc xắc chí mạng cho [param info]: đặt info.is_critical, trả về hệ số (crit_damage hoặc 1.0).
static func roll_critical(info: DamageInfo) -> float:
	info.is_critical = info.crit_chance > 0.0 and randf() < info.crit_chance
	return maxf(1.0, info.crit_damage) if info.is_critical else 1.0
