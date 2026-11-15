extends RefCounted
## Vẽ placeholder cho lớp Samurai: sheet nhân vật, ảnh hiệu ứng (vòng chém katana, kiếm khí, vết cắt) + icon kỹ năng.
## Gọi từ tools/generate_placeholder_art.gd (Samurai.generate_all()). Thay art thật: giữ nguyên đường dẫn + kích thước.

const P := preload("res://tools/placeholder_art/painter.gd")
const Characters := preload("res://tools/placeholder_art/characters.gd")

const BG := Color("1e2440")
const STEEL := Color("e8f2ff")
const CYAN := Color("7ad8ff")
const GOLD := Color("ffd060")


static func generate_all() -> void:
	Characters.humanoid("sprites/characters/samurai", Vector2i(32, 48), {
		"style": "samurai", "weapon_kind": "katana",
		"skin": Color("e2b48c"), "hair": Color("1a1418"), "armor": Color("2a2f4a"),
		"cloth": Color("9a2030"), "pants": Color("3a3044"), "boots": Color("1a1418"),
		"accent": Color("ece4d4"), "weapon": STEEL, "eyes": Color("1a1020"),
		"hat": Color("c8a060"), "scabbard": Color("3a1a1a"),
	})
	_arc("sprites/vfx/katana_arc.png")
	_wave("sprites/vfx/sword_wave.png")
	_cut("sprites/vfx/slash_cut.png")
	_icons()


## Vòng chém katana: dải cung MẢNH và sắc (mảnh hơn slash_arc), cùng bố cục 48x48 tâm (8, 24).
static func _arc(path: String) -> void:
	var img := P.new_image(Vector2i(48, 48))
	var center := Vector2(8, 24)
	var max_angle := deg_to_rad(80.0)
	for y in 48:
		for x in 48:
			var d := Vector2(x, y) - center
			var dist := d.length()
			var angle := absf(d.angle())
			var edge := 1.0 - angle / max_angle
			var inner := 22.0 - 5.0 * pow(edge, 0.7)
			if angle > max_angle or dist > 22.5 or dist < inner:
				continue
			var t := (dist - inner) / maxf(0.5, 22.5 - inner)
			var color := CYAN.lerp(Color.WHITE, t)
			color.a = snappedf(clampf(pow(edge, 0.5) * (0.45 + 0.55 * t), 0.0, 1.0), 0.25)
			if color.a > 0.0:
				img.set_pixel(x, y, color)
	P.save(img, path)


## Kiếm khí: lưỡi trăng khuyết cong về phía trước (bay sang phải), dày ở giữa, nhọn hai đầu.
static func _wave(path: String) -> void:
	var img := P.new_image(Vector2i(32, 48))
	var center := Vector2(2, 24)
	var outer := 24.0
	var max_angle := deg_to_rad(68.0)
	for y in 48:
		for x in 32:
			var d := Vector2(x, y) - center
			var dist := d.length()
			var angle := absf(d.angle())
			if angle > max_angle or dist > outer:
				continue
			var thickness := 8.0 * (1.0 - pow(angle / max_angle, 1.6))
			if dist < outer - thickness:
				continue
			var t := (dist - (outer - thickness)) / maxf(0.5, thickness)
			var color := CYAN.darkened(0.1).lerp(Color.WHITE, t)
			color.a = 0.55 + 0.45 * t
			img.set_pixel(x, y, color)
	P.save(img, path)


## Vết cắt: đường sáng 32x3, giữa trắng đậm, hai đầu nhạt dần, viền xanh nhạt.
static func _cut(path: String) -> void:
	var img := P.new_image(Vector2i(32, 3))
	for x in 32:
		var k := 1.0 - absf(x - 15.5) / 16.0
		img.set_pixel(x, 1, Color(1, 1, 1, clampf(k * 1.6, 0.0, 1.0)))
		if k > 0.35:
			var edge := CYAN
			edge.a = k * 0.6
			img.set_pixel(x, 0, edge)
			img.set_pixel(x, 2, edge)
	P.save(img, path)


static func _icons() -> void:
	# Trảm: hai nhát chéo mảnh.
	var quick := _icon_base()
	P.line(quick, Vector2i(3, 12), Vector2i(12, 3), STEEL, 1)
	P.line(quick, Vector2i(5, 13), Vector2i(13, 5), CYAN, 1)
	P.save(quick, "sprites/icons/quick_slash.png")
	# Kiếm khí: trăng khuyết.
	var wave := _icon_base()
	for y in 16:
		for x in 16:
			var d := Vector2(x, y) - Vector2(2, 8)
			if d.length() <= 11.0 and d.length() >= 8.0 and absf(d.angle()) < deg_to_rad(65.0):
				wave.set_pixel(x, y, STEEL if d.length() > 9.5 else CYAN)
	P.save(wave, "sprites/icons/sword_wave.png")
	# Thiểm ảnh trảm: vệt lướt + đường cắt đỏ.
	var dash := _icon_base()
	for i in 3:
		P.line(dash, Vector2i(2, 5 + i * 3), Vector2i(7 + i, 5 + i * 3), CYAN.darkened(0.2 * i), 1)
	P.line(dash, Vector2i(4, 13), Vector2i(14, 3), Color("ff5a5a"), 1)
	P.save(dash, "sprites/icons/shadow_dash.png")
	# Thần võ: mặt trời vàng.
	var divine := _icon_base()
	for i in 8:
		var dir := Vector2.RIGHT.rotated(TAU * i / 8.0)
		P.line(divine, Vector2i(Vector2(8, 8) + dir * 4.0), Vector2i(Vector2(8, 8) + dir * 7.0), GOLD.darkened(0.15), 1)
	P.ellipse(divine, 8, 8, 3, 3, GOLD)
	P.ellipse(divine, 7, 7, 1, 1, Color.WHITE)
	P.save(divine, "sprites/icons/divine_form.png")


static func _icon_base() -> Image:
	var img := P.new_image(Vector2i(16, 16))
	P.rect(img, 0, 0, 16, 16, BG.darkened(0.55))
	P.rect(img, 1, 1, 14, 14, BG)
	return img
