extends RefCounted
## Vẽ placeholder: vật phẩm rơi, vật thể môi trường, biểu tượng kỹ năng, đạn/hiệu ứng, ô sàn.

const P := preload("res://tools/placeholder_art/painter.gd")


# ------------------------------------------------------------------ Vật phẩm rơi

static func orb(path: String, size: int, core: Color, glow: Color) -> void:
	var img := P.new_image(Vector2i(size, size))
	var c := size / 2
	P.ellipse(img, c, c, c - 1, c - 1, glow)
	P.ellipse(img, c, c, maxi(1, c - 3), maxi(1, c - 3), core)
	img.set_pixel(c - 1, c - 1, Color.WHITE)
	P.outline(img, glow.darkened(0.6))
	P.save(img, path)


static func heart(path: String) -> void:
	var img := P.new_image(Vector2i(11, 10))
	var red := Color("e0303c")
	P.ellipse(img, 3, 3, 2, 2, red)
	P.ellipse(img, 7, 3, 2, 2, red)
	for y in range(3, 9):
		var half := 5 - (y - 3)
		P.rect(img, 5 - half, y, half * 2 + 1, 1, red)
	img.set_pixel(3, 2, Color("ffb0b0"))
	P.outline(img)
	P.save(img, path)


static func chest(path: String) -> void:
	var img := P.new_image(Vector2i(16, 13))
	P.rect(img, 1, 4, 14, 8, Color("7a4a24"))
	P.rect(img, 1, 1, 14, 4, Color("9a6030"))
	P.rect(img, 1, 4, 14, 1, Color("d9b04c"))
	P.rect(img, 7, 3, 2, 4, Color("f0d070"))
	P.rect(img, 1, 1, 1, 11, Color("d9b04c"))
	P.rect(img, 14, 1, 1, 11, Color("d9b04c"))
	P.outline(img)
	P.save(img, path)


# ------------------------------------------------------------------ Vật thể môi trường

static func crate(path: String) -> void:
	var img := P.new_image(Vector2i(20, 22))
	P.rect(img, 1, 3, 18, 18, Color("6b4a2e"))
	P.rect(img, 1, 3, 18, 2, Color("8a6440"))
	for i in 18:
		img.set_pixel(1 + i, 3 + i, Color("4a3220"))
		img.set_pixel(18 - i, 3 + i, Color("4a3220"))
	P.rect(img, 1, 3, 1, 18, Color("4a3220"))
	P.rect(img, 18, 3, 1, 18, Color("4a3220"))
	P.outline(img)
	P.save(img, path)


static func barrel(path: String, body: Color, band: Color) -> void:
	var img := P.new_image(Vector2i(16, 22))
	for y in range(2, 21):
		var bulge := 1 if y > 5 and y < 17 else 0
		P.rect(img, 2 - bulge, y, 12 + bulge * 2, 1, body)
	P.rect(img, 1, 6, 14, 2, band)
	P.rect(img, 1, 15, 14, 2, band)
	P.ellipse(img, 8, 3, 5, 1, body.lightened(0.2))
	P.rect(img, 4, 8, 1, 6, body.lightened(0.25))
	P.outline(img)
	P.save(img, path)


## 2 khung nằm ngang: [thu gai, trồi gai]
static func spike_trap(path: String) -> void:
	var frames: Array[Image] = []
	for state in 2:
		var img := P.new_image(Vector2i(24, 24))
		P.rect(img, 1, 1, 22, 22, Color("2e2836"))
		P.rect(img, 1, 1, 22, 1, Color("4a4256"))
		for gy in 3:
			for gx in 3:
				var x := 4 + gx * 7
				var y := 4 + gy * 7
				if state == 0:
					P.rect(img, x, y + 2, 3, 2, Color("141018"))
				else:
					for i in 5:
						P.rect(img, x + 1 - i / 3, y + 4 - i, 1 + (i / 3) * 0, 1, Color("c8ccd8").darkened(i * 0.05))
					P.rect(img, x, y + 3, 3, 2, Color("8a8ea0"))
		frames.append(img)
	P.save(P.sheet(frames), path)


# ------------------------------------------------------------------ Biểu tượng kỹ năng 16×16

static func icon(path: String, bg: Color, fg: Color, shape: String) -> void:
	var img := P.new_image(Vector2i(16, 16))
	P.rect(img, 0, 0, 16, 16, bg.darkened(0.55))
	P.rect(img, 1, 1, 14, 14, bg.darkened(0.25))
	match shape:
		"slash":
			P.line(img, Vector2i(3, 12), Vector2i(12, 3), fg, 2)
			P.line(img, Vector2i(3, 9), Vector2i(9, 3), fg.darkened(0.3), 1)
		"bolt":
			P.ellipse(img, 9, 7, 3, 2, fg)
			P.line(img, Vector2i(2, 12), Vector2i(7, 8), fg.darkened(0.3), 1)
		"orb":
			P.ellipse(img, 8, 8, 5, 5, fg)
			P.ellipse(img, 7, 7, 2, 2, Color.WHITE)
		"lightning":
			P.line(img, Vector2i(10, 2), Vector2i(5, 8), fg, 2)
			P.line(img, Vector2i(5, 8), Vector2i(10, 8), fg, 2)
			P.line(img, Vector2i(10, 8), Vector2i(5, 14), fg, 2)
		"nova":
			P.ring(img, 8, 8, 5.0, 2.0, fg)
			P.ellipse(img, 8, 8, 1, 1, Color.WHITE)
		"slam":
			P.rect(img, 3, 11, 10, 2, fg)
			P.line(img, Vector2i(8, 3), Vector2i(8, 9), fg, 2)
			P.line(img, Vector2i(3, 10), Vector2i(1, 8), fg.darkened(0.2), 1)
			P.line(img, Vector2i(12, 10), Vector2i(14, 8), fg.darkened(0.2), 1)
		"arrow":
			P.line(img, Vector2i(2, 13), Vector2i(13, 2), fg, 1)
			P.rect(img, 11, 2, 3, 1, fg)
			P.rect(img, 13, 2, 1, 3, fg)
		"multi":
			for i in 3:
				P.line(img, Vector2i(2, 13 - i * 4), Vector2i(13, 8 - i * 3), fg, 1)
		"dash":
			for i in 3:
				P.line(img, Vector2i(2 + i * 2, 4 + i * 4), Vector2i(10 + i * 2, 4 + i * 4), fg.darkened(i * 0.2), 1)
	P.save(img, path)


# ------------------------------------------------------------------ Đạn

static func bolt(path: String, size: Vector2i, inner: Color, outer: Color, line_color: Color) -> void:
	var img := P.new_image(size)
	var cx := size.x / 2.0
	var cy := size.y / 2.0
	for y in size.y:
		for x in size.x:
			var v := absf(x - cx) / (size.x / 2.0 - 1.0) + absf(y - cy) / (size.y / 2.0 - 0.5)
			if v <= 1.0:
				img.set_pixel(x, y, inner.lerp(outer, snappedf(v, 0.34)))
	P.outline(img, line_color)
	P.save(img, path)


static func round_shot(path: String, size: int, inner: Color, outer: Color) -> void:
	var img := P.new_image(Vector2i(size, size))
	var c := size / 2
	P.ellipse(img, c, c, c - 1, c - 1, outer)
	P.ellipse(img, c, c, maxi(1, c - 3), maxi(1, c - 3), inner)
	img.set_pixel(c - 1, c - 1, Color.WHITE)
	P.outline(img, outer.darkened(0.6))
	P.save(img, path)


static func arrow(path: String, shaft: Color, tip: Color) -> void:
	var img := P.new_image(Vector2i(16, 5))
	P.rect(img, 1, 2, 12, 1, shaft)
	P.rect(img, 13, 1, 2, 3, tip)
	P.rect(img, 15, 2, 1, 1, tip)
	P.rect(img, 0, 1, 2, 1, Color("e8e0d0"))
	P.rect(img, 0, 3, 2, 1, Color("e8e0d0"))
	P.save(img, path)


# ------------------------------------------------------------------ Sàn

static func floor_tile(path: String, base_color: Color, grout: Color, seed_value: int, moss: Color = Color.TRANSPARENT) -> void:
	var img := P.new_image(Vector2i(32, 32))
	var rng := RandomNumberGenerator.new()
	rng.seed = seed_value
	for slab_y in 2:
		for slab_x in 2:
			var base := base_color.lightened(rng.randf_range(-0.05, 0.08))
			for y in range(1, 16):
				for x in range(1, 16):
					var col := base.lightened(rng.randf_range(-0.04, 0.04))
					if moss.a > 0.0 and rng.randf() < 0.12:
						col = moss.lightened(rng.randf_range(-0.1, 0.1))
					img.set_pixel(slab_x * 16 + x, slab_y * 16 + y, col)
			for i in range(1, 15):
				img.set_pixel(slab_x * 16 + i, slab_y * 16 + 1, base.lightened(0.12))
				img.set_pixel(slab_x * 16 + 1, slab_y * 16 + i, base.lightened(0.08))
			var px := slab_x * 16 + rng.randi_range(4, 11)
			var py := slab_y * 16 + rng.randi_range(4, 11)
			for step in rng.randi_range(3, 6):
				img.set_pixel(clampi(px, 0, 31), clampi(py, 0, 31), grout.lightened(0.1))
				px += rng.randi_range(-1, 1)
				py += 1
	for i in 32:
		img.set_pixel(i, 0, grout)
		img.set_pixel(0, i, grout)
		img.set_pixel(i, 16, grout)
		img.set_pixel(16, i, grout)
	P.save(img, path)
