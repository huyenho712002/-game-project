class_name DamageCalculator
extends RefCounted
## Công thức sát thương — NƠI DUY NHẤT tính sát thương cuối cùng.
## Sát thương cuối = max(MIN_DAMAGE, round(thô × hệ số phản ứng − giáp))
## Phản ứng nguyên tố: data/combat/reactions.tres (xem ReactionData).

const MIN_DAMAGE := 1.0
const REACTIONS: ReactionTable = preload("res://data/combat/reactions.tres")


static func final_damage(raw_amount: float, armor: float, multiplier: float = 1.0) -> float:
	return maxf(MIN_DAMAGE, roundf(raw_amount * multiplier - armor))


## Phản ứng xảy ra khi đòn [param element] trúng mục tiêu có [param status] (null = không có).
static func find_reaction(element: StringName, status: StatusComponent) -> ReactionData:
	return REACTIONS.find(element, status)
