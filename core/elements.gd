class_name Elements
extends RefCounted
## Nguyên tố của đòn đánh. Dùng Elements.FIRE ... không viết chuỗi trực tiếp.
## Danh sách phải khớp @export_enum "element" trong SkillData và ReactionData.

const NONE := &"none"
const FIRE := &"fire"
const ICE := &"ice"
const LIGHTNING := &"lightning"

const _COLORS := {
	NONE: Color(1.0, 0.92, 0.8),
	FIRE: Color(1.0, 0.5, 0.15),
	ICE: Color(0.5, 0.85, 1.0),
	LIGHTNING: Color(1.0, 0.95, 0.4),
}


## Màu đặc trưng của nguyên tố (vòng báo hiệu, tia sét...).
static func color(element: StringName) -> Color:
	return _COLORS.get(element, _COLORS[NONE])
