class_name DamageCalculator
extends RefCounted
## Công thức sát thương — NƠI DUY NHẤT tính sát thương cuối cùng.
## Muốn thêm chí mạng, kháng nguyên tố... thì sửa ở đây.

const MIN_DAMAGE := 1.0


static func final_damage(raw_amount: float, armor: float) -> float:
	return maxf(MIN_DAMAGE, roundf(raw_amount - armor))
