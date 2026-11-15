class_name Direction8
extends RefCounted
## Tiện ích 8 hướng cho game top-down 3/4.
## Thứ tự theo chiều kim đồng hồ, bắt đầu từ Đông (bên phải màn hình):
##   e, se, s, sw, w, nw, n, ne

const NAMES := ["e", "se", "s", "sw", "w", "nw", "n", "ne"]

## Hướng bên trái -> hướng bên phải tương ứng (thiếu sprite hướng trái thì lật sprite hướng phải).
const MIRROR := {"w": "e", "sw": "se", "nw": "ne"}

const DEFAULT_INDEX := 2  # nhìn xuống (Nam)


static func index_from_vector(v: Vector2) -> int:
	if v.is_zero_approx():
		return DEFAULT_INDEX
	return wrapi(roundi(v.angle() / (PI / 4.0)), 0, 8)


static func name_from_vector(v: Vector2) -> String:
	return NAMES[index_from_vector(v)]
