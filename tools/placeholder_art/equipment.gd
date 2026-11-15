extends RefCounted
## Vẽ lớp trang bị chồng lên nhân vật 32×48 (EquipmentData.overlay_frames).
## Dùng chung hình học với tools/placeholder_art/characters.gd nên khớp mọi tư thế/khung.

const P := preload("res://tools/placeholder_art/painter.gd")
const Characters := preload("res://tools/placeholder_art/characters.gd")

const FRAME := Vector2i(32, 48)


static func generate_all() -> void:
	_overlay("sprites/equipment/iron_helmet", "helmet")
	_overlay("sprites/equipment/bone_armor", "bone_armor")
	_overlay("sprites/equipment/flame_blade", "flame")
	_overlay("sprites/equipment/wind_cape", "cape")


static func _overlay(path_no_ext: String, kind: String) -> void:
	var frames: Array[Image] = []
	for pose in 7:
		var img := P.new_image(FRAME)
		var g := Characters.geometry(FRAME, pose)
		match kind:
			"helmet": _draw_helmet(img, g)
			"bone_armor": _draw_bone_armor(img, g)
			"flame": _draw_flame(img, g)
			"cape": _draw_cape(img, g)
		P.outline(img)
		frames.append(img)
	frames.append(Characters.crouch_frame(frames[0]))
	frames.append(Characters.lying_frame(frames[0]))
	P.save(P.sheet(frames), path_no_ext + ".png")
	P.write_sprite_frames(path_no_ext + ".png", FRAME, Characters.ANIMS, path_no_ext + "_frames.tres")


static func _draw_helmet(img: Image, g: Dictionary) -> void:
	var cx: int = g["cx"]
	var r: int = g["head_r"]
	var cy: int = g["head_cy"]
	var steel := Color("9aa0b4")
	P.ellipse(img, cx, cy - 1, r + 1, r, steel)
	P.rect(img, cx - r - 1, cy - 1, r * 2 + 3, 2, steel.darkened(0.3))
	P.rect(img, cx - 1, cy - r - 2, 2, 2, Color("c03030"))
	P.rect(img, cx - r, cy, r * 2 + 1, 1, Color("1a1020"))


static func _draw_bone_armor(img: Image, g: Dictionary) -> void:
	var cx: int = g["cx"]
	var tw: int = g["torso_w"]
	var top: int = g["torso_top"]
	var bone := Color("e0d8c0")
	P.ellipse(img, cx - tw / 2 - 1, top + 1, 3, 2, bone)
	P.ellipse(img, cx + tw / 2 + 1, top + 1, 3, 2, bone)
	for i in 3:
		P.rect(img, cx - tw / 2 + 1, top + 3 + i * 3, tw - 2, 1, bone.darkened(0.1 * i))


static func _draw_flame(img: Image, g: Dictionary) -> void:
	var shoulder := Vector2i(int(g["cx"]) + int(g["torso_w"]) / 2, int(g["torso_top"]) + 1)
	var arm_len: int = g["arm_len"]
	var hand := Vector2i(shoulder.x, shoulder.y - int(g["swing"]) + arm_len)
	match g["weapon_mode"]:
		"raised":
			hand = Vector2i(shoulder.x + 1, shoulder.y - arm_len / 2)
		"forward":
			hand = Vector2i(shoulder.x + arm_len, shoulder.y + 2)
	P.ellipse(img, hand.x, hand.y - 1, 3, 3, Color(1.0, 0.45, 0.1, 0.9))
	P.ellipse(img, hand.x, hand.y - 2, 1, 2, Color(1.0, 0.9, 0.4))


static func _draw_cape(img: Image, g: Dictionary) -> void:
	var cx: int = g["cx"]
	var tw: int = g["torso_w"]
	var top: int = g["torso_top"]
	var bot: int = g["torso_bot"]
	var cape := Color("3a8a9a")
	var flutter := 1 if int(g["stride"]) != 0 else 0
	P.rect(img, cx - tw / 2 - 2 - flutter, top, 2, bot - top + 6, cape)
	P.rect(img, cx + tw / 2 + flutter, top, 2, bot - top + 6, cape.darkened(0.2))
	P.rect(img, cx - tw / 2, top, tw, 2, cape.lightened(0.2))
