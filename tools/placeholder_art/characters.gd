extends RefCounted
## Vẽ placeholder nhân vật/quái + ghi SpriteFrames.
## Bố cục sheet (9 khung nằm ngang):
##   0-1 idle | 2-3 run | 4-5 attack | 6 hurt | 7-8 death
## Kiểu dáng (c["style"]): knight (mặc định), robe (áo choàng dài), hood (mũ trùm), beast (lom khom), boss (sừng),
##   samurai (nón lá c["hat"], quần hakama, đai trắng = accent).
## Vũ khí (c["weapon_kind"]): sword (mặc định), katana (dài mảnh + vỏ kiếm c["scabbard"]), staff, bow, claw, none.

const P := preload("res://tools/placeholder_art/painter.gd")

const ANIMS := [
	{"name": "idle", "frames": [0, 1], "fps": 3.0, "loop": true},
	{"name": "run", "frames": [2, 3], "fps": 8.0, "loop": true},
	{"name": "attack", "frames": [4, 5], "fps": 10.0, "loop": false},
	{"name": "hurt", "frames": [6], "fps": 8.0, "loop": false},
	{"name": "death", "frames": [7, 8], "fps": 5.0, "loop": false},
]

enum Pose { IDLE, BREATHE, RUN_A, RUN_B, WINDUP, STRIKE, HURT }


## path_no_ext ví dụ "sprites/characters/warrior" -> warrior.png + warrior_frames.tres
static func humanoid(path_no_ext: String, frame: Vector2i, c: Dictionary) -> void:
	var frames: Array[Image] = []
	for pose in 7:
		var img := P.new_image(frame)
		draw_humanoid(img, frame, c, pose)
		P.outline(img)
		frames.append(img)
	frames.append(crouch_frame(frames[0]))
	frames.append(lying_frame(frames[0]))
	P.save(P.sheet(frames), path_no_ext + ".png")
	P.write_sprite_frames(path_no_ext + ".png", frame, ANIMS, path_no_ext + "_frames.tres")


static func blob(path_no_ext: String, frame: Vector2i, body: Color, highlight: Color) -> void:
	# squash > 0 = bẹp ngang, < 0 = vươn cao
	var squash: Array[int] = [0, 1, -1, 1, 2, -2, 1, 3, 0]
	var frames: Array[Image] = []
	for pose in 9:
		var layer := P.new_image(frame)
		var cx := frame.x / 2
		if pose == 8:
			P.ellipse(layer, cx, frame.y - 3, frame.x / 2 - 1, 2, body.darkened(0.3))
		else:
			var rx := frame.x / 2 - 2 + squash[pose]
			var ry := frame.y * 3 / 8 - squash[pose]
			var cy := frame.y - 2 - ry
			if pose == 6:
				cx -= 1
			P.ellipse(layer, cx, cy, rx, ry, body)
			P.ellipse(layer, cx, cy + ry / 2, rx - 1, ry / 2, body.darkened(0.25))
			P.ellipse(layer, cx - rx / 3, cy - ry / 3, maxi(1, rx / 4), maxi(1, ry / 4), highlight)
			var eye := P.OUTLINE if pose != 6 else Color.WHITE
			P.rect(layer, cx - 3, cy, 2, 2, eye)
			P.rect(layer, cx + 2, cy, 2, 2, eye)
			if pose == 5:
				P.rect(layer, cx - 2, cy + 3, 5, 2, P.OUTLINE)
		P.outline(layer)
		frames.append(layer)
	P.save(P.sheet(frames), path_no_ext + ".png")
	P.write_sprite_frames(path_no_ext + ".png", frame, ANIMS, path_no_ext + "_frames.tres")


## Hình học cơ thể theo tư thế — dùng chung cho thân và lớp trang bị chồng lên.
static func geometry(size: Vector2i, pose: int) -> Dictionary:
	var w := size.x
	var h := size.y
	var g := {}
	g["bob"] = 1 if pose in [Pose.BREATHE, Pose.RUN_B, Pose.WINDUP] else 0
	g["lean"] = -1 if pose == Pose.HURT else (1 if pose == Pose.STRIKE else 0)
	g["cx"] = w / 2 + int(g["lean"])
	g["head_r"] = maxi(3, h / 11)
	g["head_cy"] = 2 + int(g["head_r"]) + int(g["bob"])
	g["torso_w"] = maxi(6, w * 5 / 16)
	g["torso_top"] = int(g["head_cy"]) + int(g["head_r"]) + 1
	g["torso_bot"] = h * 62 / 100 + int(g["bob"])
	g["foot_y"] = h - 2
	g["leg_w"] = maxi(2, int(g["torso_w"]) / 2 - 1)
	g["arm_w"] = maxi(2, w / 14)
	g["stride"] = 2 if pose == Pose.RUN_A else (-2 if pose == Pose.RUN_B else 0)
	g["arm_len"] = int(g["torso_bot"]) - int(g["torso_top"]) - 2
	g["swing"] = int(g["stride"]) / 2
	g["weapon_mode"] = "raised" if pose == Pose.WINDUP else ("forward" if pose == Pose.STRIKE else "hold")
	return g


static func draw_humanoid(img: Image, size: Vector2i, c: Dictionary, pose: int) -> void:
	var g := geometry(size, pose)
	var style: String = c.get("style", "knight")
	var cx: int = g["cx"]
	var torso_w: int = g["torso_w"]
	var torso_top: int = g["torso_top"]
	var torso_bot: int = g["torso_bot"]
	var foot_y: int = g["foot_y"]
	var leg_w: int = g["leg_w"]
	var arm_w: int = g["arm_w"]
	var stride: int = g["stride"]
	var head_r: int = g["head_r"]
	var head_cy: int = g["head_cy"]
	if style == "beast":
		head_cy += head_r
		torso_top += head_r

	# Áo choàng phía sau
	P.rect(img, cx - torso_w / 2 - 1, torso_top + 1, torso_w + 2, torso_bot - torso_top + 4, (c["cloth"] as Color).darkened(0.35))
	# Chân / váy áo
	if style == "robe":
		for y in range(torso_bot - 2, foot_y + 1):
			var spread := (y - torso_bot) / 3
			P.rect(img, cx - torso_w / 2 - spread, y, torso_w + spread * 2, 1, c["cloth"])
		P.rect(img, cx - torso_w / 2 - 2, foot_y - 1, torso_w + 4, 2, (c["cloth"] as Color).darkened(0.3))
	elif style == "samurai":
		_draw_hakama(img, c, cx, torso_w, torso_bot, foot_y, leg_w, stride)
	else:
		var left_x := cx - leg_w - 1
		var right_x := cx + 1
		var left_foot := foot_y - (2 if stride > 0 else 0)
		var right_foot := foot_y - (2 if stride < 0 else 0)
		P.rect(img, left_x, torso_bot, leg_w, left_foot - torso_bot, c["pants"])
		P.rect(img, right_x, torso_bot, leg_w, right_foot - torso_bot, c["pants"])
		P.rect(img, left_x - 1, left_foot - 2, leg_w + 1, 3, c["boots"])
		P.rect(img, right_x, right_foot - 2, leg_w + 1, 3, c["boots"])
	# Thân
	P.rect(img, cx - torso_w / 2, torso_top, torso_w, torso_bot - torso_top, c["armor"])
	P.rect(img, cx - torso_w / 2, torso_top, 1, torso_bot - torso_top, (c["armor"] as Color).lightened(0.25))
	P.rect(img, cx - torso_w / 2 + 2, torso_top + 2, torso_w - 4, maxi(2, (torso_bot - torso_top) / 3), c["cloth"])
	P.rect(img, cx - torso_w / 2, torso_bot - 2, torso_w, 1, c["accent"])
	if style == "samurai":
		_draw_kimono(img, c, cx, torso_w, torso_top, torso_bot)
	if c.get("weapon_kind", "") == "katana":
		var hip := Vector2i(cx - torso_w / 2, torso_bot - 2)
		P.line(img, hip + Vector2i(2, -1), hip + Vector2i(-5, 5), c.get("scabbard", Color("3a1a1a")), 2)
	# Tay
	_draw_arms_and_weapon(img, g, c, cx, torso_w, torso_top, arm_w)
	# Đầu
	P.ellipse(img, cx, head_cy, head_r, head_r + 1, c["skin"])
	var hair_bottom := head_cy if style != "hood" else head_cy + head_r
	for y in range(head_cy - head_r - 1, hair_bottom):
		for x in range(cx - head_r - 1, cx + head_r + 2):
			if x >= 0 and y >= 0 and x < img.get_width() and y < img.get_height() and img.get_pixel(x, y).a > 0.0:
				if style != "hood" or y < head_cy or absi(x - cx) >= head_r - 1:
					img.set_pixel(x, y, c["hair"])
	if style == "hood":
		P.rect(img, cx - head_r - 1, head_cy - head_r, 1, head_r * 2, c["hair"])
		P.rect(img, cx + head_r + 1, head_cy - head_r, 1, head_r * 2, c["hair"])
	if style == "samurai":
		_draw_kasa(img, c, cx, head_cy, head_r)
	if style == "boss":
		for side in [-1, 1]:
			P.line(img, Vector2i(cx + side * (head_r - 1), head_cy - head_r), Vector2i(cx + side * (head_r + 3), head_cy - head_r - 5), c["accent"], 2)
	var eye_y := head_cy + 1
	if pose == Pose.HURT:
		P.rect(img, cx - 2, eye_y, 1, 1, Color.WHITE)
		P.rect(img, cx + 1, eye_y, 1, 1, Color.WHITE)
	else:
		img.set_pixel(clampi(cx - 2, 0, size.x - 1), eye_y, c["eyes"])
		img.set_pixel(clampi(cx + 1, 0, size.x - 1), eye_y, c["eyes"])


static func _draw_arms_and_weapon(img: Image, g: Dictionary, c: Dictionary, cx: int, torso_w: int, torso_top: int, arm_w: int) -> void:
	var arm_len: int = g["arm_len"]
	var swing: int = g["swing"]
	var mode: String = g["weapon_mode"]
	var arm_color := (c["armor"] as Color).darkened(0.2)
	# Tay trái (phía sau)
	P.rect(img, cx - torso_w / 2 - arm_w, torso_top + 1 + swing, arm_w, arm_len, arm_color)
	P.rect(img, cx - torso_w / 2 - arm_w, torso_top + 1 + swing + arm_len, arm_w, 2, c["skin"])
	# Tay phải cầm vũ khí
	var shoulder := Vector2i(cx + torso_w / 2, torso_top + 1)
	var hand := Vector2i(shoulder.x, shoulder.y - swing + arm_len)
	if mode == "raised":
		hand = Vector2i(shoulder.x + 1, shoulder.y - arm_len / 2)
	elif mode == "forward":
		hand = Vector2i(shoulder.x + arm_len, shoulder.y + 2)
	P.line(img, shoulder, hand, arm_color, arm_w)
	P.rect(img, hand.x - 1, hand.y, 2, 2, c["skin"])
	var kind: String = c.get("weapon_kind", "sword")
	var weapon: Color = c["weapon"]
	var w := img.get_width()
	match kind:
		"sword":
			if mode == "forward":
				P.line(img, hand, Vector2i(mini(w - 1, hand.x + arm_len), hand.y), weapon, maxi(1, w / 24))
			elif mode == "raised":
				P.line(img, hand, Vector2i(hand.x - arm_len / 2, hand.y - arm_len), weapon, maxi(1, w / 24))
			else:
				P.line(img, Vector2i(hand.x + arm_w, hand.y), Vector2i(hand.x + arm_w, maxi(0, torso_top - int(g["head_r"]))), weapon, maxi(1, w / 24))
			P.rect(img, hand.x - 1, hand.y - 1, 3, 1, c["accent"])
		"katana":
			var blade := arm_len * 4 / 3
			var tip := Vector2i(hand.x + arm_w, maxi(0, hand.y - blade))
			if mode == "forward":
				tip = Vector2i(mini(w - 1, hand.x + blade), hand.y - 1)
			elif mode == "raised":
				tip = Vector2i(maxi(0, hand.x - blade / 2), maxi(0, hand.y - blade))
			P.line(img, hand, tip, weapon, 1)
			P.rect(img, hand.x - 1, hand.y - 1, 3, 3, c["accent"])
			P.rect(img, hand.x, hand.y, 1, 1, (c["boots"] as Color))
		"staff":
			var top := Vector2i(hand.x + arm_w, maxi(1, torso_top - int(g["head_r"]) * 2))
			if mode == "forward":
				top = Vector2i(mini(w - 2, hand.x + arm_len), hand.y - 3)
			P.line(img, Vector2i(hand.x + arm_w, hand.y + 4), top, weapon, 1)
			P.ellipse(img, top.x, top.y, 2, 2, c["accent"])
		"bow":
			var bx := mini(w - 3, hand.x + 2 + (2 if mode == "forward" else 0))
			for y in range(-6, 7):
				var bend := int(round(2.0 * (1.0 - pow(y / 6.0, 2))))
				P.rect(img, bx + bend, hand.y + y, 1, 1, weapon)
			P.line(img, Vector2i(bx, hand.y - 6), Vector2i(bx, hand.y + 6), (c["accent"] as Color).lightened(0.3), 1)
		"claw":
			for i in 3:
				P.line(img, Vector2i(hand.x, hand.y + i), Vector2i(hand.x + 3 + (3 if mode == "forward" else 0), hand.y + i * 2), weapon, 1)


static func crouch_frame(src: Image) -> Image:
	var size := src.get_size()
	var scaled := src.duplicate() as Image
	scaled.resize(size.x, int(size.y * 0.72), Image.INTERPOLATE_NEAREST)
	var out := P.new_image(size)
	out.blit_rect(scaled, Rect2i(Vector2i.ZERO, scaled.get_size()), Vector2i(0, size.y - scaled.get_height()))
	return out


static func lying_frame(src: Image) -> Image:
	var size := src.get_size()
	var rotated := src.duplicate() as Image
	rotated.rotate_90(CLOCKWISE)
	var target_h := maxi(4, int(size.x * float(rotated.get_height()) / rotated.get_width()))
	rotated.resize(size.x, target_h, Image.INTERPOLATE_NEAREST)
	var out := P.new_image(size)
	out.blit_rect(rotated, Rect2i(Vector2i.ZERO, rotated.get_size()), Vector2i(0, size.y - target_h))
	for y in size.y:
		for x in size.x:
			var p := out.get_pixel(x, y)
			if p.a > 0.0:
				out.set_pixel(x, y, p.darkened(0.25))
	return out


## Samurai: quần hakama ống rộng xoè dần, có đường xẻ giữa; bàn chân lộ dưới gấu quần.
static func _draw_hakama(img: Image, c: Dictionary, cx: int, torso_w: int, torso_bot: int, foot_y: int, leg_w: int, stride: int) -> void:
	var pants: Color = c["pants"]
	for y in range(torso_bot, foot_y - 1):
		var spread := (y - torso_bot) / 4
		P.rect(img, cx - torso_w / 2 - 1 - spread, y, torso_w + 2 + spread * 2, 1, pants)
	P.rect(img, cx, torso_bot + 3, 1, maxi(1, foot_y - torso_bot - 4), pants.darkened(0.4))
	P.rect(img, cx - leg_w - 1 + stride, foot_y - 1, leg_w, 2, c["boots"])
	P.rect(img, cx + 1 - stride, foot_y - 1, leg_w, 2, c["boots"])


## Samurai: cổ áo chữ V (lớp áo trong màu cloth) + đai trắng to.
static func _draw_kimono(img: Image, c: Dictionary, cx: int, torso_w: int, torso_top: int, torso_bot: int) -> void:
	var collar := (c["cloth"] as Color)
	for i in range(0, mini(5, (torso_bot - torso_top) / 2)):
		P.rect(img, cx - 2 + i / 2, torso_top + i, 1, 1, collar)
		P.rect(img, cx + 1 - i / 2, torso_top + i, 1, 1, collar.lightened(0.15))
	P.rect(img, cx - torso_w / 2, torso_bot - 4, torso_w, 3, c["accent"])
	P.rect(img, cx - torso_w / 2, torso_bot - 2, torso_w, 1, (c["accent"] as Color).darkened(0.3))


## Samurai: nón lá hình chóp rộng hơn đầu, che tóc, có viền tối bên dưới.
static func _draw_kasa(img: Image, c: Dictionary, cx: int, head_cy: int, head_r: int) -> void:
	var hat: Color = c.get("hat", Color("c8a060"))
	var top := head_cy - head_r - 2
	for i in 5:
		var half := 1 + i * 2
		P.rect(img, cx - half, top + i, half * 2 + 1, 1, hat if i < 4 else hat.darkened(0.35))
	P.rect(img, cx - 1, top - 1, 3, 1, hat.lightened(0.2))
