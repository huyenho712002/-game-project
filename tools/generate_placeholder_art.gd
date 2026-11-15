extends SceneTree
## Tạo ảnh PLACEHOLDER pixel art cho giai đoạn dựng gameplay.
## Thay bằng art thật: GIỮ NGUYÊN đường dẫn, kích thước khung và bố cục sheet (xem docs/04).
##
## Chạy (trong thư mục project):
##   D:\Tools\Godot\Godot_v4.7.2-stable_win64.exe --headless --path . --script res://tools/generate_placeholder_art.gd
## CẢNH BÁO: ghi đè file cùng tên. Không chạy lại sau khi đã có art thật.
##
## Bố cục sheet nhân vật/quái: 4 khung nằm ngang = [idle_0, idle_1, run_0, run_1]

const OUTLINE := Color("140d1c")


func _init() -> void:
	_humanoid_sheet("sprites/characters/warrior.png", Vector2i(32, 48), {
		"skin": Color("e2b48c"), "hair": Color("4a2f24"), "armor": Color("8b90a0"),
		"cloth": Color("8e2a36"), "pants": Color("3a3247"), "boots": Color("2a2030"),
		"accent": Color("d9b04c"), "weapon": Color("cfd8e6"), "eyes": Color("1a1020"),
	})
	_humanoid_sheet("sprites/enemies/skeleton.png", Vector2i(32, 40), {
		"skin": Color("d8d2bf"), "hair": Color("b9b29c"), "armor": Color("c9c2ac"),
		"cloth": Color("4a4038"), "pants": Color("bdb6a0"), "boots": Color("7d7565"),
		"accent": Color("6b5a3a"), "weapon": Color("8a7a66"), "eyes": Color("ff3b3b"),
	})
	_humanoid_sheet("sprites/enemies/bone_knight.png", Vector2i(48, 56), {
		"skin": Color("cfc8b4"), "hair": Color("3a3448"), "armor": Color("4b4560"),
		"cloth": Color("5a1f3a"), "pants": Color("2e2a3c"), "boots": Color("1e1a28"),
		"accent": Color("b0442e"), "weapon": Color("9aa3b8"), "eyes": Color("ff5a2a"),
	})
	_blob_sheet("sprites/enemies/slime.png", Vector2i(24, 24), Color("4caf50"), Color("b0f08e"))
	_blob_sheet("sprites/enemies/venom_slime.png", Vector2i(24, 24), Color("7b3fa0"), Color("d39cf0"))
	_slash_arc("sprites/vfx/slash_arc.png")
	_frost_bolt("sprites/vfx/frost_bolt.png")
	_shadow("sprites/shared/shadow.png")
	_floor_tile("tiles/floor_stone.png")
	print("Placeholder art generated.")
	quit()


# ------------------------------------------------------------------ Nhân vật hình người

func _humanoid_sheet(path: String, frame: Vector2i, c: Dictionary) -> void:
	var img := _new_image(Vector2i(frame.x * 4, frame.y))
	for pose in 4:
		var layer := _new_image(frame)
		_draw_humanoid(layer, frame, c, pose)
		_outline(layer)
		img.blit_rect(layer, Rect2i(Vector2i.ZERO, frame), Vector2i(frame.x * pose, 0))
	_save(img, path)


## pose: 0 idle, 1 idle (thở), 2 run A, 3 run B
func _draw_humanoid(img: Image, size: Vector2i, c: Dictionary, pose: int) -> void:
	var w := size.x
	var h := size.y
	var cx := w / 2
	var bob := 1 if pose == 1 or pose == 3 else 0
	var head_r := maxi(3, h / 11)
	var head_cy := 2 + head_r + bob
	var torso_w := maxi(6, w * 5 / 16)
	var torso_top := head_cy + head_r + 1
	var torso_bot := h * 62 / 100 + bob
	var foot_y := h - 2
	var leg_w := maxi(2, torso_w / 2 - 1)
	var arm_w := maxi(2, w / 14)
	var stride := 2 if pose == 2 else (-2 if pose == 3 else 0)

	# Áo choàng phía sau
	_rect(img, cx - torso_w / 2 - 1, torso_top + 1, torso_w + 2, torso_bot - torso_top + 4, (c["cloth"] as Color).darkened(0.35))
	# Chân + giày
	var left_x := cx - leg_w - 1
	var right_x := cx + 1
	var left_foot := foot_y - (2 if stride > 0 else 0)
	var right_foot := foot_y - (2 if stride < 0 else 0)
	_rect(img, left_x, torso_bot, leg_w, left_foot - torso_bot, c["pants"])
	_rect(img, right_x, torso_bot, leg_w, right_foot - torso_bot, c["pants"])
	_rect(img, left_x - 1, left_foot - 2, leg_w + 1, 3, c["boots"])
	_rect(img, right_x, right_foot - 2, leg_w + 1, 3, c["boots"])
	# Thân
	_rect(img, cx - torso_w / 2, torso_top, torso_w, torso_bot - torso_top, c["armor"])
	_rect(img, cx - torso_w / 2, torso_top, 1, torso_bot - torso_top, (c["armor"] as Color).lightened(0.25))
	_rect(img, cx - torso_w / 2 + 2, torso_top + 2, torso_w - 4, maxi(2, (torso_bot - torso_top) / 3), c["cloth"])
	_rect(img, cx - torso_w / 2, torso_bot - 2, torso_w, 1, c["accent"])
	_rect(img, cx - torso_w / 2, torso_bot - 1, torso_w, 3, c["cloth"])
	# Tay (vung tay khi chạy)
	var arm_len := torso_bot - torso_top - 2
	var swing := stride / 2
	_rect(img, cx - torso_w / 2 - arm_w, torso_top + 1 + swing, arm_w, arm_len, (c["armor"] as Color).darkened(0.2))
	_rect(img, cx + torso_w / 2, torso_top + 1 - swing, arm_w, arm_len, (c["armor"] as Color).darkened(0.2))
	_rect(img, cx - torso_w / 2 - arm_w, torso_top + 1 + swing + arm_len, arm_w, 2, c["skin"])
	_rect(img, cx + torso_w / 2, torso_top + 1 - swing + arm_len, arm_w, 2, c["skin"])
	# Vũ khí bên tay phải
	var weapon_x := cx + torso_w / 2 + arm_w
	var hand_y := torso_top + 1 - swing + arm_len
	_rect(img, weapon_x, torso_top - head_r, maxi(1, w / 24), hand_y - torso_top + head_r + 1, c["weapon"])
	_rect(img, weapon_x - 1, hand_y - 1, 3, 1, c["accent"])
	# Đầu
	_ellipse(img, cx, head_cy, head_r, head_r + 1, c["skin"])
	for y in range(head_cy - head_r - 1, head_cy):
		for x in range(cx - head_r, cx + head_r + 1):
			if img.get_pixel(x, y).a > 0.0:
				img.set_pixel(x, y, c["hair"])
	img.set_pixel(cx - 2, head_cy + 1, c["eyes"])
	img.set_pixel(cx + 1, head_cy + 1, c["eyes"])


# ------------------------------------------------------------------ Slime

func _blob_sheet(path: String, frame: Vector2i, body: Color, highlight: Color) -> void:
	var img := _new_image(Vector2i(frame.x * 4, frame.y))
	# [bình thường, bẹp, vươn cao, bẹp]
	var squash: Array[int] = [0, 1, -1, 1]
	for pose in 4:
		var layer := _new_image(frame)
		var rx := frame.x / 2 - 2 + squash[pose]
		var ry := frame.y * 3 / 8 - squash[pose]
		var cy := frame.y - 2 - ry
		var cx := frame.x / 2
		_ellipse(layer, cx, cy, rx, ry, body)
		_ellipse(layer, cx, cy + ry / 2, rx - 1, ry / 2, body.darkened(0.25))
		_ellipse(layer, cx - rx / 3, cy - ry / 3, maxi(1, rx / 4), maxi(1, ry / 4), highlight)
		_rect(layer, cx - 3, cy, 2, 2, OUTLINE)
		_rect(layer, cx + 2, cy, 2, 2, OUTLINE)
		_outline(layer)
		img.blit_rect(layer, Rect2i(Vector2i.ZERO, frame), Vector2i(frame.x * pose, 0))
	_save(img, path)


# ------------------------------------------------------------------ VFX

func _slash_arc(path: String) -> void:
	var img := _new_image(Vector2i(48, 48))
	var center := Vector2(8, 24)
	var max_angle := deg_to_rad(75.0)
	for y in 48:
		for x in 48:
			var d := Vector2(x, y) - center
			var dist := d.length()
			var angle := absf(d.angle())
			if dist < 11.0 or dist > 22.0 or angle > max_angle:
				continue
			var t := (dist - 11.0) / 11.0
			var alpha := pow(1.0 - angle / max_angle, 0.6) * (0.35 + 0.65 * t)
			alpha = snappedf(alpha, 0.25)
			if alpha <= 0.0:
				continue
			var color := Color(1.0, 0.72, 0.3).lerp(Color(1.0, 1.0, 0.92), t)
			color.a = alpha
			img.set_pixel(x, y, color)
	_save(img, path)


func _frost_bolt(path: String) -> void:
	var img := _new_image(Vector2i(16, 16))
	for y in 16:
		for x in 16:
			var v := absf(x - 8.0) / 7.0 + absf(y - 8.0) / 3.5
			if v <= 1.0:
				img.set_pixel(x, y, Color(1, 1, 1).lerp(Color(0.35, 0.8, 1.0), snappedf(v, 0.34)))
	_outline(img, Color("1b3a7a"))
	_save(img, path)


func _shadow(path: String) -> void:
	var img := _new_image(Vector2i(16, 6))
	_ellipse(img, 8, 3, 7, 2, Color(0, 0, 0, 0.35))
	_save(img, path)


# ------------------------------------------------------------------ Sàn

func _floor_tile(path: String) -> void:
	var img := _new_image(Vector2i(32, 32))
	var rng := RandomNumberGenerator.new()
	rng.seed = 1337
	var grout := Color("110d16")
	for slab_y in 2:
		for slab_x in 2:
			var base := Color("231d2b").lightened(rng.randf_range(-0.05, 0.08))
			for y in range(1, 16):
				for x in range(1, 16):
					img.set_pixel(slab_x * 16 + x, slab_y * 16 + y, base.lightened(rng.randf_range(-0.04, 0.04)))
			# Viền sáng góc trên-trái của phiến đá
			for i in range(1, 15):
				img.set_pixel(slab_x * 16 + i, slab_y * 16 + 1, base.lightened(0.12))
				img.set_pixel(slab_x * 16 + 1, slab_y * 16 + i, base.lightened(0.08))
			# Vết nứt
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
	_save(img, path)


# ------------------------------------------------------------------ Tiện ích vẽ

func _new_image(size: Vector2i) -> Image:
	return Image.create_empty(size.x, size.y, false, Image.FORMAT_RGBA8)


func _rect(img: Image, x: int, y: int, w: int, h: int, color: Color) -> void:
	var r := Rect2i(x, y, w, h).intersection(Rect2i(Vector2i.ZERO, img.get_size()))
	if r.has_area():
		img.fill_rect(r, color)


func _ellipse(img: Image, cx: int, cy: int, rx: int, ry: int, color: Color) -> void:
	for y in range(cy - ry, cy + ry + 1):
		for x in range(cx - rx, cx + rx + 1):
			if x < 0 or y < 0 or x >= img.get_width() or y >= img.get_height():
				continue
			var nx := (x - cx) / (rx + 0.5)
			var ny := (y - cy) / (ry + 0.5)
			if nx * nx + ny * ny <= 1.0:
				img.set_pixel(x, y, color)


## Viền 1px quanh các pixel không trong suốt.
func _outline(img: Image, color: Color = OUTLINE) -> void:
	var src := img.duplicate() as Image
	for y in img.get_height():
		for x in img.get_width():
			if src.get_pixel(x, y).a > 0.0:
				continue
			for offset: Vector2i in [Vector2i.LEFT, Vector2i.RIGHT, Vector2i.UP, Vector2i.DOWN]:
				var n := Vector2i(x, y) + offset
				if n.x >= 0 and n.y >= 0 and n.x < img.get_width() and n.y < img.get_height() and src.get_pixel(n.x, n.y).a > 0.5:
					img.set_pixel(x, y, color)
					break


func _save(img: Image, relative_path: String) -> void:
	var path := "res://assets/" + relative_path
	DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path(path.get_base_dir()))
	var err := img.save_png(path)
	if err != OK:
		push_error("Không lưu được %s (lỗi %d)" % [path, err])
