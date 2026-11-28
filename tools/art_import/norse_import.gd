extends SceneTree
## Công cụ 1 lần: chuyển art gốc trong art_source/norse/ (Godot bỏ qua thư mục này) thành art dùng trong game.
## Không phải code game. Chạy 2 bước (bước 2 cần Godot import ảnh của bước 1 trước):
##   Godot --headless --path . -s res://tools/art_import/norse_import.gd -- --images
##   Godot --headless --path . --import
##   Godot --headless --path . -s res://tools/art_import/norse_import.gd -- --frames
##
## GIỮ NGUYÊN TỪNG PIXEL: không thu nhỏ art nhân vật/quái (thu nhỏ làm nhoè pixel art). Chỉ phóng to số NGUYÊN (×2).
## - Chiến binh Bắc Âu: sheet 192px/ô (8 hàng hướng), dùng nguyên pixel gốc → SpriteFrames.
## - Quái (Draugr, Jötunn băng): chỉ có 1 ảnh đứng / hướng → tự sinh khung thở / chạy nhún / vung đòn / trúng đòn
##   chỉ bằng dịch NGUYÊN pixel (dịch hàng, nghiêng bậc thang) trên ảnh gốc, rồi mới phóng ×2 (Jötunn = người khổng lồ).
##   Muốn animation thật: xuất sheet animation cho quái từ Pixel Forge, thay ảnh rồi chạy lại.
## - Vật phẩm: tách nền hồng (magenta), cắt sát, thu về icon 32px.

const SRC := "res://art_source/norse"
const OUT_HERO := "res://assets/sprites/characters/norse_warrior"
const OUT_ENEMY := "res://assets/sprites/enemies"
const OUT_ITEM := "res://assets/sprites/items/norse"

## Thứ tự hàng trong sheet gốc của Pixel Forge / make_character.py.
const SRC_ROWS := ["s", "se", "e", "ne", "n", "nw", "w", "sw"]
## Thứ tự hướng trong game (Direction8.NAMES) — sheet quái sinh ra theo thứ tự này.
const DIRS := ["e", "se", "s", "sw", "w", "nw", "n", "ne"]
const MONSTER_FILES := {"s": "0_S", "se": "1_SE", "e": "2_E", "ne": "3_NE", "n": "4_N", "nw": "5_NW", "w": "6_W", "sw": "7_SW"}

const HERO_SCALE := 1
## [tên sheet gốc, tên animation trong game, fps, lặp, chỉ lấy N khung đầu (0 = tất cả)]
const HERO_ANIMS := [
	["idle", "idle", 3.0, true, 0],
	["run", "run", 12.0, true, 0],
	["attack", "attack", 14.0, false, 0],
	["block", "hurt", 10.0, false, 2],
	["lie", "death", 6.0, false, 0],
]

## id quái → hệ số phóng NGUYÊN (ô gốc 192px). 2 = mỗi pixel thành 2×2.
const MONSTERS := {"draugr": 1, "frost_jotunn": 2}
## Cột trong sheet quái: [animation, cột đầu, số khung, fps, lặp]
const MONSTER_ANIMS := [
	["idle", 0, 2, 2.5, true],
	["run", 2, 4, 8.0, true],
	["attack", 6, 3, 9.0, false],
	["hurt", 9, 1, 8.0, false],
]
const MONSTER_COLUMNS := 10

const ITEMS := ["viking_axe", "rune_sword", "round_shield", "rune_stone", "health_potion", "mana_potion", "gold_coins"]
const ICON_SIZE := 32


func _initialize() -> void:
	var args := OS.get_cmdline_user_args()
	if "--images" in args:
		_hero_images()
		for id: String in MONSTERS:
			_monster_sheet(id, 192 * MONSTERS[id])
		for id: String in ITEMS:
			_item_icon(id)
		print("[ART] Xong bước 1 (ảnh). Chạy --import rồi --frames.")
	elif "--frames" in args:
		_hero_frames()
		for id: String in MONSTERS:
			_monster_frames(id, 192 * MONSTERS[id])
		print("[ART] Xong bước 2 (SpriteFrames).")
	else:
		print("[ART] Thiếu lệnh: --images | --frames")
	quit()


# ---------------------------------------------------------------- nhân vật

func _hero_images() -> void:
	DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path(OUT_HERO))
	for a: Array in HERO_ANIMS:
		var img := _load(SRC.path_join("norse_warrior/%s.png" % a[0]))
		img = _rescale(img, HERO_SCALE)
		img.save_png(ProjectSettings.globalize_path(OUT_HERO.path_join("norse_warrior_%s.png" % a[1])))
	var idle := _load(OUT_HERO.path_join("norse_warrior_idle.png"))
	var cell := int(192 * HERO_SCALE)
	_print_feet("norse_warrior", idle.get_region(Rect2i(0, 0, cell, cell)), cell)


func _hero_frames() -> void:
	var frames := SpriteFrames.new()
	frames.remove_animation(&"default")
	var cell := int(192 * HERO_SCALE)
	for a: Array in HERO_ANIMS:
		var tex := load(OUT_HERO.path_join("norse_warrior_%s.png" % a[1])) as Texture2D
		var count: int = tex.get_width() / cell
		if a[4] > 0:
			count = mini(count, a[4])
		for row in SRC_ROWS.size():
			var anim := StringName("%s_%s" % [a[1], SRC_ROWS[row]])
			frames.add_animation(anim)
			frames.set_animation_speed(anim, a[2])
			frames.set_animation_loop(anim, a[3])
			for col in count:
				frames.add_frame(anim, _atlas(tex, Rect2(col * cell, row * cell, cell, cell)))
	_save(frames, OUT_HERO.path_join("norse_warrior_frames.tres"))


# ---------------------------------------------------------------- quái

func _monster_sheet(id: String, cell: int) -> void:
	var factor := cell / 192
	var out := Image.create_empty(cell * MONSTER_COLUMNS, cell * DIRS.size(), false, Image.FORMAT_RGBA8)
	for row in DIRS.size():
		var dir: String = DIRS[row]
		var base := _load(SRC.path_join("%s/%s.png" % [id, MONSTER_FILES[dir]]))
		var feet := _feet_y(base)
		var body := base.get_used_rect()
		# thở: phần trên ngực (từ đây lên) hạ 1px
		var chest := body.position.y + int(body.size.y * 0.55)
		var f := _dir_vector(dir)
		var lean := signf(f.x)
		# [nghiêng (px lệch ở đỉnh đầu), dời x, dời y, thở]
		var poses := [
			[0, 0, 0, false], [0, 0, 0, true],                                      # idle
			[3 * lean, 0, -2, false], [2 * lean, 0, 0, true],                        # run
			[3 * lean, 0, -2, false], [4 * lean, 0, 0, true],
			[-5 * lean, -roundi(f.x * 3), -roundi(f.y * 2), false],                  # attack: lấy đà
			[8 * lean, roundi(f.x * 9), roundi(f.y * 6), true],                      #         vung
			[3 * lean, roundi(f.x * 3), roundi(f.y * 2), false],                     #         thu về
			[-4 * lean, -roundi(f.x * 5), -roundi(f.y * 3), false],                  # hurt
		]
		for col in poses.size():
			var p: Array = poses[col]
			var frame := _shift_pose(base, feet, body.size.y, int(p[0]), Vector2i(int(p[1]), int(p[2])), chest if p[3] else -1)
			frame = _rescale(frame, factor)
			out.blit_rect(frame, Rect2i(0, 0, cell, cell), Vector2i(col * cell, row * cell))
	var dir_path := OUT_ENEMY.path_join(id)
	DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path(dir_path))
	out.save_png(ProjectSettings.globalize_path(dir_path.path_join("%s.png" % id)))
	_print_feet(id, out.get_region(Rect2i(0, 2 * cell, cell, cell)), cell)


func _monster_frames(id: String, cell: int) -> void:
	var tex := load(OUT_ENEMY.path_join("%s/%s.png" % [id, id])) as Texture2D
	var frames := SpriteFrames.new()
	frames.remove_animation(&"default")
	for a: Array in MONSTER_ANIMS:
		for row in DIRS.size():
			var anim := StringName("%s_%s" % [a[0], DIRS[row]])
			frames.add_animation(anim)
			frames.set_animation_speed(anim, a[3])
			frames.set_animation_loop(anim, a[4])
			for i in a[2]:
				frames.add_frame(anim, _atlas(tex, Rect2((a[1] + i) * cell, row * cell, cell, cell)))
	_save(frames, OUT_ENEMY.path_join("%s/%s_frames.tres" % [id, id]))


## Tạo dáng chỉ bằng dịch NGUYÊN pixel (không nội suy → giữ nét pixel art):
## nghiêng = mỗi hàng lệch ngang tỉ lệ độ cao trên chân (đỉnh đầu lệch [param lean_px]); [param move] dời cả hình;
## [param breathe_row] >= 0 → mọi hàng phía trên hạ 1px (ngực xẹp xuống khi thở ra).
func _shift_pose(src: Image, feet: int, height: int, lean_px: int, move: Vector2i, breathe_row: int) -> Image:
	var w := src.get_width()
	var h := src.get_height()
	var out := Image.create_empty(w, h, false, Image.FORMAT_RGBA8)
	for oy in h:
		var sy := oy - move.y
		if breathe_row >= 0 and sy <= breathe_row:
			sy -= 1
		if sy < 0 or sy >= h:
			continue
		var rise := clampf(float(feet - sy) / maxf(1.0, height), 0.0, 1.0)
		var dx := move.x + roundi(lean_px * rise)
		for ox in w:
			var sx := ox - dx
			if sx >= 0 and sx < w:
				out.set_pixel(ox, oy, src.get_pixel(sx, sy))
	return out


## Biến dạng ảnh quanh điểm chân [param pivot]: co giãn (sx, sy), nghiêng (đầu lệch theo shear × chiều cao), dời [param move].
func _pose(src: Image, pivot: Vector2, sx: float, sy: float, shear: float, move: Vector2) -> Image:
	var w := src.get_width()
	var h := src.get_height()
	var out := Image.create_empty(w, h, false, Image.FORMAT_RGBA8)
	for oy in h:
		for ox in w:
			var y1 := oy - pivot.y - move.y
			var x1 := ox - pivot.x - move.x
			var y := y1 / sy
			var x := (x1 + shear * y1) / sx
			var ix := roundi(pivot.x + x)
			var iy := roundi(pivot.y + y)
			if ix >= 0 and iy >= 0 and ix < w and iy < h:
				out.set_pixel(ox, oy, src.get_pixel(ix, iy))
	return out


func _dir_vector(dir: String) -> Vector2:
	return Vector2.RIGHT.rotated(DIRS.find(dir) * PI / 4.0)


# ---------------------------------------------------------------- vật phẩm

func _item_icon(id: String) -> void:
	var img := _load(SRC.path_join("items/%s.png" % id))
	img.convert(Image.FORMAT_RGBA8)
	_key_magenta(img)
	var box := img.get_used_rect()
	img = img.get_region(box)
	var side := maxi(box.size.x, box.size.y)
	var square := Image.create_empty(side, side, false, Image.FORMAT_RGBA8)
	square.blit_rect(img, Rect2i(Vector2i.ZERO, box.size), Vector2i((side - box.size.x) / 2, (side - box.size.y) / 2))
	var icon := _downscale(square, float(ICON_SIZE) / side)
	DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path(OUT_ITEM))
	icon.save_png(ProjectSettings.globalize_path(OUT_ITEM.path_join("%s.png" % id)))


## Tô trong suốt vùng nền hồng nối với mép ảnh (loang từ 4 cạnh) + khử viền hồng sát vật.
func _key_magenta(img: Image) -> void:
	var w := img.get_width()
	var h := img.get_height()
	var seen := PackedByteArray()
	seen.resize(w * h)
	var stack: Array[Vector2i] = []
	for x in w:
		stack.append(Vector2i(x, 0))
		stack.append(Vector2i(x, h - 1))
	for y in h:
		stack.append(Vector2i(0, y))
		stack.append(Vector2i(w - 1, y))
	while not stack.is_empty():
		var p: Vector2i = stack.pop_back()
		if p.x < 0 or p.y < 0 or p.x >= w or p.y >= h or seen[p.y * w + p.x]:
			continue
		seen[p.y * w + p.x] = 1
		if not _is_magenta(img.get_pixelv(p)):
			continue
		img.set_pixelv(p, Color(0, 0, 0, 0))
		stack.append(p + Vector2i.RIGHT)
		stack.append(p + Vector2i.LEFT)
		stack.append(p + Vector2i.DOWN)
		stack.append(p + Vector2i.UP)
	# viền: pixel còn ánh hồng cạnh vùng trong suốt → bỏ
	for pass_i in 2:
		var clear: Array[Vector2i] = []
		for y in range(1, h - 1):
			for x in range(1, w - 1):
				var c := img.get_pixel(x, y)
				if c.a == 0.0 or not _is_pinkish(c):
					continue
				if img.get_pixel(x + 1, y).a == 0.0 or img.get_pixel(x - 1, y).a == 0.0 \
						or img.get_pixel(x, y + 1).a == 0.0 or img.get_pixel(x, y - 1).a == 0.0:
					clear.append(Vector2i(x, y))
		for p in clear:
			img.set_pixelv(p, Color(0, 0, 0, 0))


func _is_magenta(c: Color) -> bool:
	return c.r > 0.45 and c.b > 0.25 and c.g < 0.45 and c.r > c.g * 1.6 and c.b > c.g * 1.25


func _is_pinkish(c: Color) -> bool:
	return c.r > 0.35 and c.b > 0.2 and c.r > c.g * 1.3 and c.b > c.g * 1.1


# ---------------------------------------------------------------- tiện ích

func _load(path: String) -> Image:
	var img := Image.load_from_file(ProjectSettings.globalize_path(path))
	img.convert(Image.FORMAT_RGBA8)
	return img


## Đổi cỡ: 1 = giữ nguyên; số nguyên > 1 = phóng to từng pixel (nearest); khác = thu nhỏ Lanczos (chỉ dùng cho icon).
func _rescale(img: Image, factor: float) -> Image:
	if is_equal_approx(factor, 1.0):
		return img.duplicate() as Image
	if factor > 1.0 and is_equal_approx(factor, roundf(factor)):
		var out := img.duplicate() as Image
		out.resize(img.get_width() * int(factor), img.get_height() * int(factor), Image.INTERPOLATE_NEAREST)
		return out
	return _downscale(img, factor)


## Thu nhỏ Lanczos trên màu đã nhân alpha (không viền đen), rồi làm sắc viền: alpha < 0.5 → trong suốt, còn lại đặc.
func _downscale(img: Image, factor: float) -> Image:
	var out := img.duplicate() as Image
	out.convert(Image.FORMAT_RGBAF)
	out.premultiply_alpha()
	out.resize(maxi(1, roundi(img.get_width() * factor)), maxi(1, roundi(img.get_height() * factor)), Image.INTERPOLATE_LANCZOS)
	for y in out.get_height():
		for x in out.get_width():
			var c := out.get_pixel(x, y)
			if c.a < 0.5:
				out.set_pixel(x, y, Color(0, 0, 0, 0))
			else:
				out.set_pixel(x, y, Color(clampf(c.r / c.a, 0, 1), clampf(c.g / c.a, 0, 1), clampf(c.b / c.a, 0, 1), 1.0))
	out.convert(Image.FORMAT_RGBA8)
	return out


## Hàng pixel thấp nhất còn hình (bàn chân).
func _feet_y(img: Image) -> int:
	var r := img.get_used_rect()
	return r.position.y + r.size.y - 1


func _print_feet(id: String, frame: Image, cell: int) -> void:
	var r := frame.get_used_rect()
	var feet := r.position.y + r.size.y
	print("[ART] %s: ô %d, thân %dx%d, chân y=%d → sprite_offset.y = %d" % [id, cell, r.size.x, r.size.y, feet, -(feet - cell / 2)])


func _atlas(tex: Texture2D, region: Rect2) -> AtlasTexture:
	var a := AtlasTexture.new()
	a.atlas = tex
	a.region = region
	return a


func _save(res: Resource, path: String) -> void:
	var err := ResourceSaver.save(res, path)
	print("[ART] lưu %s: %s" % [path, "OK" if err == OK else "LỖI %d" % err])
