class_name PixelGrid
extends RefCounted
## Công cụ art (không phải code game): ép ảnh vẽ (tranh nền mềm, nét cọ) về đúng lưới pixel art.
##   1. Gộp mỗi khối block×block điểm thành 1 pixel (lấy màu trung bình; trong suốt nếu quá nửa khối trong suốt).
##   2. Giảm còn [param colors] màu (median cut) → mảng màu phẳng như pixel art vẽ tay, hết dải màu mịn.
##   3. Xoá điểm lẻ loi (1 pixel khác màu bị 4 hàng xóm cùng màu bao quanh) → bớt nhiễu.
##   4. Phóng lại đúng cỡ cũ bằng nearest → mỗi pixel art = khối block×block sắc nét.
## Chạy nhiều lần vẫn ra cùng kết quả (ảnh đã đúng lưới giữ nguyên).


static func snap(src: Image, block: int = 2, colors: int = 32) -> Image:
	var img := src.duplicate() as Image
	img.convert(Image.FORMAT_RGBA8)
	var w := img.get_width() / block
	var h := img.get_height() / block
	var small := Image.create(w, h, false, Image.FORMAT_RGBA8)
	# Bảng tần suất theo màu rút gọn 5 bit/kênh (tối đa 32768 ô) → median cut nhanh.
	var hist := {}  # key 15 bit -> [số điểm, tổng r, tổng g, tổng b]
	var pixel_keys := PackedInt32Array()
	pixel_keys.resize(w * h)
	pixel_keys.fill(-1)
	for y in h:
		for x in w:
			var sum := Vector3.ZERO
			var solid := 0
			for dy in block:
				for dx in block:
					var c := img.get_pixel(x * block + dx, y * block + dy)
					if c.a >= 0.5:
						sum += Vector3(c.r, c.g, c.b)
						solid += 1
			if solid * 2 < block * block:
				small.set_pixel(x, y, Color(0, 0, 0, 0))
				continue
			var avg := sum / solid
			small.set_pixel(x, y, Color(avg.x, avg.y, avg.z, 1.0))
			var key := _key(avg)
			pixel_keys[y * w + x] = key
			var e: Array = hist.get(key, [0, 0.0, 0.0, 0.0])
			e[0] += 1
			e[1] += avg.x
			e[2] += avg.y
			e[3] += avg.z
			hist[key] = e
	var palette := _median_cut(hist, colors)
	var lookup := {}
	for key: int in hist:
		var e: Array = hist[key]
		lookup[key] = _nearest(Color(e[1] / e[0], e[2] / e[0], e[3] / e[0]), palette)
	for y in h:
		for x in w:
			var key := pixel_keys[y * w + x]
			if key >= 0:
				small.set_pixel(x, y, lookup[key])
	_despeckle(small)
	small.resize(w * block, h * block, Image.INTERPOLATE_NEAREST)
	# Giữ đúng cỡ gốc nếu cạnh không chia hết cho block.
	if small.get_size() != img.get_size():
		var full := Image.create(img.get_width(), img.get_height(), false, Image.FORMAT_RGBA8)
		full.blit_rect(small, Rect2i(Vector2i.ZERO, small.get_size()), Vector2i.ZERO)
		return full
	return small


static func _key(c: Vector3) -> int:
	return (mini(int(c.x * 32.0), 31) << 10) | (mini(int(c.y * 32.0), 31) << 5) | mini(int(c.z * 32.0), 31)


static func _channel(key: int, axis: int) -> int:
	return (key >> (10 - axis * 5)) & 31


## Median cut có trọng số (số điểm): chia hộp màu theo kênh rộng nhất tới khi đủ [param n] hộp.
static func _median_cut(hist: Dictionary, n: int) -> Array[Color]:
	var boxes: Array = [_box(hist.keys(), hist)]
	while boxes.size() < n:
		var best := -1
		for i in boxes.size():
			if boxes[i]["keys"].size() > 1 and (best < 0 or boxes[i]["score"] > boxes[best]["score"]):
				best = i
		if best < 0:
			break
		var box: Dictionary = boxes[best]
		var axis: int = box["axis"]
		var keys: Array = box["keys"]
		# Sắp theo kênh bằng sort gốc: ghép (giá trị kênh << 15 | key) rồi tách lại.
		var packed := PackedInt32Array()
		for key: int in keys:
			packed.append((_channel(key, axis) << 15) | key)
		packed.sort()
		keys = []
		for v in packed:
			keys.append(v & 32767)
		var run := 0
		var cut := 1
		for i in keys.size():
			run += int(hist[keys[i]][0])
			if run * 2 >= int(box["weight"]):
				cut = clampi(i + 1, 1, keys.size() - 1)
				break
		boxes[best] = _box(keys.slice(0, cut), hist)
		boxes.append(_box(keys.slice(cut), hist))
	var palette: Array[Color] = []
	for box: Dictionary in boxes:
		var acc := Vector3.ZERO
		for key: int in box["keys"]:
			var e: Array = hist[key]
			acc += Vector3(e[1], e[2], e[3])
		acc /= float(box["weight"])
		palette.append(Color(acc.x, acc.y, acc.z, 1.0))
	return palette


static func _box(keys: Array, hist: Dictionary) -> Dictionary:
	var lo := [31, 31, 31]
	var hi := [0, 0, 0]
	var weight := 0
	for key: int in keys:
		weight += int(hist[key][0])
		for a in 3:
			var v := _channel(key, a)
			lo[a] = mini(lo[a], v)
			hi[a] = maxi(hi[a], v)
	var axis := 0
	for a in 3:
		if hi[a] - lo[a] > hi[axis] - lo[axis]:
			axis = a
	return {"keys": keys, "weight": weight, "axis": axis, "score": float(hi[axis] - lo[axis]) * sqrt(float(weight))}


## Màu gần nhất trong bảng (khoảng cách RGB có trọng số theo độ nhạy mắt).
static func _nearest(c: Color, palette: Array[Color]) -> Color:
	var best := palette[0]
	var best_d := INF
	for p in palette:
		var d := 0.3 * pow(c.r - p.r, 2) + 0.59 * pow(c.g - p.g, 2) + 0.11 * pow(c.b - p.b, 2)
		if d < best_d:
			best_d = d
			best = p
	return best


static func _despeckle(img: Image) -> void:
	var src := img.duplicate() as Image
	for y in range(1, img.get_height() - 1):
		for x in range(1, img.get_width() - 1):
			var c := src.get_pixel(x, y)
			var l := src.get_pixel(x - 1, y)
			if l != c and l == src.get_pixel(x + 1, y) and l == src.get_pixel(x, y - 1) and l == src.get_pixel(x, y + 1):
				img.set_pixel(x, y, l)
