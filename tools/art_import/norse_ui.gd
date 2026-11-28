extends SceneTree
## Công cụ: vẽ bộ giao diện pixel phong cách Bắc Âu (sắt đen, viền đồng, đinh tán, rune băng phát sáng) ra PNG.
## Không phải code game. Chạy: Godot --headless --path . -s res://tools/art_import/norse_ui.gd
## Ảnh ra: assets/ui/norse/*.png — dùng trong ui/theme/game_theme.tres (StyleBoxTexture, 9-slice).
## Đổi màu: sửa bảng màu P bên dưới rồi chạy lại.

const OUT := "res://assets/ui/norse"

const P := {
	"ink": Color8(7, 8, 11),
	"iron0": Color8(16, 18, 24),
	"iron1": Color8(24, 28, 36),
	"iron2": Color8(36, 41, 52),
	"iron3": Color8(54, 61, 76),
	"bronze0": Color8(74, 48, 24),
	"bronze1": Color8(122, 84, 38),
	"bronze2": Color8(176, 128, 56),
	"gold": Color8(228, 182, 88),
	"gold_hi": Color8(255, 228, 150),
	"rune": Color8(70, 205, 255),
	"rune_hi": Color8(170, 240, 255),
	"blood0": Color8(92, 16, 26),
	"blood1": Color8(160, 28, 44),
	"blood2": Color8(222, 66, 78),
	"ice0": Color8(30, 70, 120),
	"ice1": Color8(60, 140, 200),
	"ice2": Color8(150, 220, 255),
	"exp0": Color8(20, 90, 90),
	"exp1": Color8(50, 190, 170),
	"exp2": Color8(160, 255, 220),
	"grey": Color8(80, 82, 90),
}

## Rune Futhark 5×7 (1 = nét).
const RUNES := [
	["10100", "10100", "11000", "10100", "11000", "10000", "10000"],  # fehu
	["11100", "10010", "10010", "10010", "10010", "10010", "10010"],  # uruz
	["10000", "11000", "10100", "11000", "10000", "10000", "10000"],  # thurisaz
	["10001", "10010", "10100", "11000", "10100", "10010", "10001"],  # (kenaz-ish)
	["00100", "01110", "10101", "00100", "00100", "00100", "00100"],  # algiz
	["00100", "01110", "10101", "00100", "00100", "00100", "00100"],
	["10001", "01010", "00100", "01010", "10001", "00000", "00000"],  # gebo
	["00100", "01110", "10101", "00100", "00100", "00100", "00100"],  # tiwaz-like
	["10001", "11011", "10101", "10001", "10001", "10001", "10001"],  # mannaz
	["01110", "10001", "10001", "01110", "01010", "10001", "10001"],  # othala
	["10010", "10100", "11000", "10100", "10010", "10001", "10000"],  # laguz-ish
	["11110", "10001", "11110", "10001", "11110", "00000", "00000"],  # berkano
]


func _initialize() -> void:
	DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path(OUT))
	_save(_panel(), "panel")
	_save(_panel_light(), "panel_light")
	_save(_button("normal"), "button_normal")
	_save(_button("hover"), "button_hover")
	_save(_button("pressed"), "button_pressed")
	_save(_button("disabled"), "button_disabled")
	_save(_focus(), "focus")
	_save(_bar_frame(), "bar_frame")
	_save(_bar_fill("blood"), "bar_hp")
	_save(_bar_fill("ice"), "bar_boss")
	_save(_bar_fill("exp"), "bar_exp")
	_save(_rune_strip(), "rune_strip")
	_save(_slot(false), "slot")
	_save(_slot(true), "slot_ready")
	_save(_vignette(), "vignette")
	_fonts()
	_shadow()
	_slash_arc("res://assets/sprites/vfx/slash_arc.png", [Color8(244, 251, 255), Color8(160, 230, 255), Color8(60, 150, 215), Color8(30, 80, 150)])
	_slash_arc("res://assets/sprites/vfx/fire_arc.png", [Color8(255, 250, 210), Color8(255, 200, 80), Color8(235, 110, 30), Color8(150, 40, 20)])
	print("[UI] Xong — assets/ui/norse/")
	quit()


# ---------------------------------------------------------------- khung

## Khung lớn 48×48, cắt 9 ô margin 12: viền mực + 2px đồng (sáng trên-trái, tối dưới-phải) + đinh tán + nút rune ở góc.
func _panel() -> Image:
	var s := 48
	var img := _img(s, s)
	# nền sắt có vân ngang mờ (tấm sắt rèn)
	for y in s:
		for x in s:
			var c: Color = P.iron0 if (y / 3 + x / 16) % 2 == 0 else P.iron1
			if _hash(x, y) < 0.06:
				c = P.iron2
			img.set_pixel(x, y, c)
	_frame(img, Rect2i(0, 0, s, s), "bronze")
	for corner in [Vector2i(3, 3), Vector2i(s - 10, 3), Vector2i(3, s - 10), Vector2i(s - 10, s - 10)]:
		_knot(img, corner)
	return img


## Khung nhẹ 24×24 margin 6 (hộp thông tin, toast): nền tối trong suốt nhẹ + viền đồng mảnh.
func _panel_light() -> Image:
	var s := 24
	var img := _img(s, s)
	img.fill_rect(Rect2i(1, 1, s - 2, s - 2), Color(P.iron0, 0.88))
	_outline(img, Rect2i(0, 0, s, s), P.ink)
	_outline(img, Rect2i(1, 1, s - 2, s - 2), P.bronze1)
	for c in [Vector2i(1, 1), Vector2i(s - 2, 1), Vector2i(1, s - 2), Vector2i(s - 2, s - 2)]:
		img.set_pixelv(c, P.gold)
	return img


## Nút 32×20, margin 6: tấm sắt + viền đồng; hover viền vàng + vạch rune xanh; pressed lún xuống.
func _button(state: String) -> Image:
	var w := 32
	var h := 20
	var img := _img(w, h)
	var top: Color = P.iron2
	var bottom: Color = P.iron1
	var edge := "bronze"
	match state:
		"hover":
			top = P.iron3
			bottom = P.iron2
			edge = "gold"
		"pressed":
			top = P.iron0
			bottom = P.iron1
			edge = "gold"
		"disabled":
			top = P.iron1
			bottom = P.iron0
			edge = "grey"
	for y in h:
		for x in w:
			img.set_pixel(x, y, top if y < h / 2 else bottom)
	_frame(img, Rect2i(0, 0, w, h), edge, state == "pressed")
	if state == "hover":
		for x in range(5, w - 5):
			img.set_pixel(x, h - 4, P.rune if x % 3 != 0 else P.rune_hi)
	if state != "disabled":
		# đinh tán 2 bên
		for p in [Vector2i(4, h / 2 - 1), Vector2i(w - 5, h / 2 - 1)]:
			img.set_pixelv(p, P.gold_hi if state == "hover" else P.bronze2)
			img.set_pixelv(p + Vector2i(0, 1), P.bronze0)
	return img


## Viền chọn (bàn phím/tay cầm): rune xanh phát sáng, giữa trong suốt.
func _focus() -> Image:
	var w := 32
	var h := 20
	var img := _img(w, h)
	_outline(img, Rect2i(0, 0, w, h), P.rune_hi)
	_outline(img, Rect2i(1, 1, w - 2, h - 2), Color(P.rune, 0.55))
	return img


## Khung thanh máu 16×10, margin 3: lõm tối, viền đồng.
func _bar_frame() -> Image:
	var w := 16
	var h := 10
	var img := _img(w, h)
	img.fill_rect(Rect2i(0, 0, w, h), P.ink)
	img.fill_rect(Rect2i(2, 2, w - 4, h - 4), P.iron0)
	_outline(img, Rect2i(1, 1, w - 2, h - 2), P.bronze1)
	for x in range(2, w - 2):
		img.set_pixel(x, 1, P.bronze2)
	img.set_pixel(1, 1, P.gold)
	img.set_pixel(w - 2, 1, P.gold)
	return img


## Ruột thanh 12×10, margin 2 trong suốt (để lộ khung khi vẽ chồng), lõi 8×6 lặp ngang: 3 tông + vạch sáng trên.
func _bar_fill(kind: String) -> Image:
	var w := 12
	var h := 10
	var img := _img(w, h)
	var c0: Color = P[kind + "0"]
	var c1: Color = P[kind + "1"]
	var c2: Color = P[kind + "2"]
	for y in range(2, h - 2):
		for x in range(2, w - 2):
			var c := c1
			if y == 2:
				c = c2
			elif y >= h - 4:
				c = c0
			img.set_pixel(x, y, c)
	return img


## Dải rune trang trí 120×9 (dưới tiêu đề): rune xanh giữa hai vạch đồng.
func _rune_strip() -> Image:
	var w := 120
	var h := 9
	var img := _img(w, h)
	for x in w:
		var fade := 1.0 - absf(x - w / 2.0) / (w / 2.0)
		img.set_pixel(x, 0, Color(P.bronze2, fade))
		img.set_pixel(x, h - 1, Color(P.bronze1, fade))
	var x0 := 6
	var i := 0
	while x0 + 5 < w - 6:
		var glyph: Array = RUNES[i % RUNES.size()]
		var fade := 1.0 - absf(x0 + 2 - w / 2.0) / (w / 2.0)
		for gy in 7:
			for gx in 5:
				if String(glyph[gy])[gx] == "1":
					img.set_pixel(x0 + gx, 1 + gy, Color(P.rune_hi if gy == 0 else P.rune, 0.35 + 0.65 * fade))
		x0 += 8
		i += 1
	return img


## Ô kỹ năng 28×28, margin 7: đá tối, góc đồng; sẵn sàng → góc vàng + viền rune.
func _slot(ready: bool) -> Image:
	var s := 28
	var img := _img(s, s)
	img.fill_rect(Rect2i(0, 0, s, s), P.ink)
	img.fill_rect(Rect2i(2, 2, s - 4, s - 4), Color(P.iron0, 0.92))
	_outline(img, Rect2i(1, 1, s - 2, s - 2), P.rune if ready else P.iron3)
	var c: Color = P.gold if ready else P.bronze1
	for corner: Vector2i in [Vector2i(0, 0), Vector2i(s - 5, 0), Vector2i(0, s - 5), Vector2i(s - 5, s - 5)]:
		for i in 5:
			var hx: int = corner.x + (i if corner.x == 0 else 4 - i)
			var vy: int = corner.y + (i if corner.y == 0 else 4 - i)
			img.set_pixel(hx, corner.y + (0 if corner.y == 0 else 4), c)
			img.set_pixel(corner.x + (0 if corner.x == 0 else 4), vy, c)
	return img


## Viền tối 4 góc màn hình 160×90 (kéo giãn ra cả màn): đậm dần về góc, giữa trong suốt.
func _vignette() -> Image:
	var w := 160
	var h := 90
	var img := _img(w, h)
	for y in h:
		for x in w:
			var d := Vector2((x + 0.5) / w - 0.5, ((y + 0.5) / h - 0.5) * 0.9).length() / 0.62
			var a := clampf((d - 0.55) / 0.45, 0.0, 1.0)
			a = floorf(a * a * 6.0) / 6.0 * 0.75  # bậc thang kiểu pixel
			img.set_pixel(x, y, Color(0.02, 0.025, 0.05, a))
	return img


## Vệt chém 48×48 (gốc như ảnh cũ: offset (-8,-24), cong về bên phải): trăng lưỡi liềm 4 tông, nét sắc,
## mép ngoài sáng nhất, đuôi phía trong mờ dần theo bậc (không mờ nhoè).
func _slash_arc(path: String, tones: Array) -> void:
	var s := 48
	var img := _img(s, s)
	var outer_c := Vector2(4, 24)
	var inner_c := Vector2(-3, 24)
	for y in range(3, s - 3):
		for x in s:
			var p := Vector2(x + 0.5, y + 0.5)
			var d_out := 31.0 - p.distance_to(outer_c)
			var d_in := p.distance_to(inner_c) - 29.0
			if d_out < 0.0 or d_in < 0.0:
				continue
			var tip := absf(y - 24.0) / 21.0  # 0 ở giữa, 1 ở mũi
			if d_out > 7.0 * (1.0 - tip * tip) + 0.8:
				continue
			var c: Color = tones[3]
			var a := 0.55
			if d_out < 1.3:
				c = tones[0]
				a = 1.0
			elif d_out < 2.8:
				c = tones[1]
				a = 1.0
			elif d_out < 4.6:
				c = tones[2]
				a = 0.85
			img.set_pixel(x, y, Color(c, a))
	img.save_png(ProjectSettings.globalize_path(path))


## Bóng dưới chân (assets/sprites/shared/shadow.png, giữ cỡ 16×6 cũ): elip đậm ở giữa, mờ dần ra mép.
## Node Shadow dùng lọc mượt (texture_filter Linear) → phóng to cho boss vẫn là elip mềm, không thành ô vuông.
func _shadow() -> void:
	var w := 16
	var h := 6
	var img := _img(w, h)
	for y in h:
		for x in w:
			var d := Vector2((x + 0.5 - w / 2.0) / (w / 2.0), (y + 0.5 - h / 2.0) / (h / 2.0)).length()
			var a := clampf(1.0 - d, 0.0, 1.0)
			img.set_pixel(x, y, Color(0.02, 0.02, 0.05, minf(0.55, a * 0.9)))
	img.save_png(ProjectSettings.globalize_path("res://assets/sprites/shared/shadow.png"))


# ---------------------------------------------------------------- font

## Font pixel có dấu tiếng Việt (SIL OFL, giấy phép trong assets/fonts/): tắt khử răng cưa để nét sắc.
## VT323 = chữ thường (cỡ 16), Tiny5 đậm = tiêu đề (cỡ 16 / 24 / 32).
func _fonts() -> void:
	var vt := _pixel_font("res://art_source/fonts/VT323-Regular.ttf")
	ResourceSaver.save(vt, "res://assets/fonts/vt323.res")
	var tiny := _pixel_font("res://art_source/fonts/Tiny5.ttf")
	ResourceSaver.save(tiny, "res://assets/fonts/tiny5.res")
	var bold := FontVariation.new()
	bold.base_font = load("res://assets/fonts/tiny5.res")
	bold.variation_opentype = {TextServerManager.get_primary_interface().name_to_tag("wght"): 800}
	ResourceSaver.save(bold, "res://assets/fonts/tiny5_bold.tres")


func _pixel_font(path: String) -> FontFile:
	var f := FontFile.new()
	f.data = FileAccess.get_file_as_bytes(ProjectSettings.globalize_path(path))
	f.antialiasing = TextServer.FONT_ANTIALIASING_NONE
	f.hinting = TextServer.HINTING_NONE
	f.subpixel_positioning = TextServer.SUBPIXEL_POSITIONING_DISABLED
	f.generate_mipmaps = false
	f.force_autohinter = false
	return f


# ---------------------------------------------------------------- nét vẽ

func _frame(img: Image, r: Rect2i, metal: String, sunken := false) -> void:
	var hi: Color
	var mid: Color
	var lo: Color
	match metal:
		"gold":
			hi = P.gold_hi
			mid = P.gold
			lo = P.bronze1
		"grey":
			hi = P.iron3
			mid = P.grey
			lo = P.iron2
		_:
			hi = P.gold
			mid = P.bronze2
			lo = P.bronze0
	if sunken:
		var t := hi
		hi = lo
		lo = t
	_outline(img, r, P.ink)
	var inner := r.grow(-1)
	for x in range(inner.position.x, inner.end.x):
		img.set_pixel(x, inner.position.y, hi)
		img.set_pixel(x, inner.position.y + 1, mid)
		img.set_pixel(x, inner.end.y - 1, lo)
		img.set_pixel(x, inner.end.y - 2, mid)
	for y in range(inner.position.y, inner.end.y):
		img.set_pixel(inner.position.x, y, hi)
		img.set_pixel(inner.position.x + 1, y, mid)
		img.set_pixel(inner.end.x - 1, y, lo)
		img.set_pixel(inner.end.x - 2, y, mid)
	_outline(img, inner.grow(-2), P.ink)


## Nút thắt 7×7 ở góc khung: hình thoi vàng + tâm rune xanh.
func _knot(img: Image, at: Vector2i) -> void:
	var shape := ["...#...", "..#g#..", ".#g.g#.", "#g.r.g#", ".#g.g#.", "..#g#..", "...#..."]
	for y in 7:
		for x in 7:
			var ch: String = shape[y][x]
			if ch == "#":
				img.set_pixel(at.x + x, at.y + y, P.bronze0)
			elif ch == "g":
				img.set_pixel(at.x + x, at.y + y, P.gold)
			elif ch == "r":
				img.set_pixel(at.x + x, at.y + y, P.rune_hi)


func _outline(img: Image, r: Rect2i, c: Color) -> void:
	for x in range(r.position.x, r.end.x):
		img.set_pixel(x, r.position.y, c)
		img.set_pixel(x, r.end.y - 1, c)
	for y in range(r.position.y, r.end.y):
		img.set_pixel(r.position.x, y, c)
		img.set_pixel(r.end.x - 1, y, c)


func _img(w: int, h: int) -> Image:
	return Image.create_empty(w, h, false, Image.FORMAT_RGBA8)


func _hash(x: int, y: int) -> float:
	return fposmod(sin(x * 12.9898 + y * 78.233) * 43758.5453, 1.0)


func _save(img: Image, name: String) -> void:
	img.save_png(ProjectSettings.globalize_path(OUT.path_join(name + ".png")))
