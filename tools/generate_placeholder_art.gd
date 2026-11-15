extends SceneTree
## Tạo ảnh PLACEHOLDER pixel art + SpriteFrames (.tres) cho giai đoạn dựng gameplay.
## Thay bằng art thật: GIỮ NGUYÊN đường dẫn, kích thước khung và bố cục sheet (xem docs/04).
##
## Chạy (trong thư mục project), rồi chạy --import:
##   D:\Tools\Godot\Godot_v4.7.2-stable_win64.exe --headless --path . --script res://tools/generate_placeholder_art.gd
## CẢNH BÁO: ghi đè file cùng tên. Không chạy lại sau khi đã có art thật.
##
## Bố cục sheet nhân vật/quái: 9 khung nằm ngang (xem tools/placeholder_art/characters.gd)

const P := preload("res://tools/placeholder_art/painter.gd")
const Characters := preload("res://tools/placeholder_art/characters.gd")
const Items := preload("res://tools/placeholder_art/items.gd")
const Equipment := preload("res://tools/placeholder_art/equipment.gd")
const Samurai := preload("res://tools/placeholder_art/samurai.gd")


func _init() -> void:
	_characters()
	_enemies()
	_items_and_props()
	_icons()
	_vfx()
	Equipment.generate_all()
	Samurai.generate_all()
	Items.floor_tile("tiles/floor_stone.png", Color("231d2b"), Color("110d16"), 1337)
	Items.floor_tile("tiles/floor_swamp.png", Color("1e2a22"), Color("0c120e"), 4242, Color("2f4a26"))
	Items.floor_tile("tiles/floor_ash.png", Color("2c1e1c"), Color("140a0a"), 777, Color("4a2418"))
	print("Placeholder art generated.")
	quit()


func _characters() -> void:
	Characters.humanoid("sprites/characters/warrior", Vector2i(32, 48), {
		"skin": Color("e2b48c"), "hair": Color("4a2f24"), "armor": Color("8b90a0"),
		"cloth": Color("8e2a36"), "pants": Color("3a3247"), "boots": Color("2a2030"),
		"accent": Color("d9b04c"), "weapon": Color("cfd8e6"), "eyes": Color("1a1020"),
	})
	Characters.humanoid("sprites/characters/mage", Vector2i(32, 48), {
		"style": "robe", "weapon_kind": "staff",
		"skin": Color("e8c4a0"), "hair": Color("d8d8e8"), "armor": Color("3a3a7a"),
		"cloth": Color("4a2a8a"), "pants": Color("2a2050"), "boots": Color("1a1430"),
		"accent": Color("ff9a3a"), "weapon": Color("8a6a4a"), "eyes": Color("1a1020"),
	})
	Characters.humanoid("sprites/characters/ranger", Vector2i(32, 48), {
		"style": "hood", "weapon_kind": "bow",
		"skin": Color("d8a880"), "hair": Color("2e4a2a"), "armor": Color("5a6a3a"),
		"cloth": Color("3a5a2e"), "pants": Color("4a3a2a"), "boots": Color("2a2018"),
		"accent": Color("c8a060"), "weapon": Color("9a6a3a"), "eyes": Color("1a1020"),
	})
	Characters.humanoid("sprites/characters/npc_seer", Vector2i(32, 48), {
		"style": "hood", "weapon_kind": "staff",
		"skin": Color("c8a888"), "hair": Color("5a3a6a"), "armor": Color("4a3a5a"),
		"cloth": Color("6a4a7a"), "pants": Color("3a2a4a"), "boots": Color("2a1a30"),
		"accent": Color("7ae0c0"), "weapon": Color("6a5a4a"), "eyes": Color("7ae0c0"),
	})


func _enemies() -> void:
	Characters.humanoid("sprites/enemies/skeleton", Vector2i(32, 40), {
		"skin": Color("d8d2bf"), "hair": Color("b9b29c"), "armor": Color("c9c2ac"),
		"cloth": Color("4a4038"), "pants": Color("bdb6a0"), "boots": Color("7d7565"),
		"accent": Color("6b5a3a"), "weapon": Color("8a7a66"), "eyes": Color("ff3b3b"),
	})
	Characters.humanoid("sprites/enemies/skeleton_archer", Vector2i(32, 40), {
		"weapon_kind": "bow",
		"skin": Color("d0cab4"), "hair": Color("8a8470"), "armor": Color("a9a28c"),
		"cloth": Color("2e3a4a"), "pants": Color("b5ae98"), "boots": Color("6d6555"),
		"accent": Color("4a6a8a"), "weapon": Color("7a5a3a"), "eyes": Color("5ab0ff"),
	})
	Characters.humanoid("sprites/enemies/ghoul", Vector2i(32, 40), {
		"style": "beast", "weapon_kind": "claw",
		"skin": Color("6a7a5a"), "hair": Color("3a4030"), "armor": Color("5a6a4a"),
		"cloth": Color("3a2a2a"), "pants": Color("4a5a3a"), "boots": Color("2a3020"),
		"accent": Color("8a3a2a"), "weapon": Color("d8d0b0"), "eyes": Color("ffe040"),
	})
	Characters.humanoid("sprites/enemies/bone_knight", Vector2i(48, 56), {
		"skin": Color("cfc8b4"), "hair": Color("3a3448"), "armor": Color("4b4560"),
		"cloth": Color("5a1f3a"), "pants": Color("2e2a3c"), "boots": Color("1e1a28"),
		"accent": Color("b0442e"), "weapon": Color("9aa3b8"), "eyes": Color("ff5a2a"),
	})
	Characters.humanoid("sprites/enemies/ash_lord", Vector2i(96, 112), {
		"style": "boss",
		"skin": Color("3a2a2a"), "hair": Color("1a1010"), "armor": Color("4a3030"),
		"cloth": Color("8a2a10"), "pants": Color("2a1a1a"), "boots": Color("140a0a"),
		"accent": Color("ff8a2a"), "weapon": Color("ff5a20"), "eyes": Color("ffd040"),
	})
	Characters.blob("sprites/enemies/slime", Vector2i(24, 24), Color("4caf50"), Color("b0f08e"))
	Characters.blob("sprites/enemies/venom_slime", Vector2i(24, 24), Color("7b3fa0"), Color("d39cf0"))
	Characters.blob("sprites/enemies/ember_slime", Vector2i(24, 24), Color("c8501a"), Color("ffc060"))


func _items_and_props() -> void:
	Items.orb("sprites/items/exp_orb.png", 7, Color("9ae8ff"), Color("3a8ae0"))
	Items.orb("sprites/items/exp_orb_big.png", 11, Color("e0b0ff"), Color("8a3ae0"))
	Items.heart("sprites/items/heart.png")
	Items.chest("sprites/items/chest.png")
	Items.crate("sprites/props/crate.png")
	Items.barrel("sprites/props/barrel_explosive.png", Color("8a2a1a"), Color("2a2020"))
	Items.spike_trap("sprites/props/spike_trap.png")
	_shadow("sprites/shared/shadow.png")


func _icons() -> void:
	Items.icon("sprites/icons/basic_slash.png", Color("8a8a9a"), Color("f0f0ff"), "slash")
	Items.icon("sprites/icons/frost_bolt.png", Color("2a6aaa"), Color("aaf0ff"), "bolt")
	Items.icon("sprites/icons/ground_slam.png", Color("6a5a3a"), Color("e8d0a0"), "slam")
	Items.icon("sprites/icons/fire_slash.png", Color("aa3a1a"), Color("ffc060"), "slash")
	Items.icon("sprites/icons/arcane_bolt.png", Color("5a3a9a"), Color("e0c0ff"), "bolt")
	Items.icon("sprites/icons/fireball.png", Color("aa3a1a"), Color("ffb040"), "orb")
	Items.icon("sprites/icons/chain_lightning.png", Color("6a6a1a"), Color("fff080"), "lightning")
	Items.icon("sprites/icons/frost_nova.png", Color("2a6aaa"), Color("c0f8ff"), "nova")
	Items.icon("sprites/icons/arrow.png", Color("5a4a2a"), Color("e8d8b0"), "arrow")
	Items.icon("sprites/icons/multishot.png", Color("4a5a2a"), Color("e0f0b0"), "multi")
	Items.icon("sprites/icons/poison_arrow.png", Color("4a2a6a"), Color("b0ff80"), "arrow")
	Items.icon("sprites/icons/lightning_arrow.png", Color("6a6a1a"), Color("fff080"), "arrow")
	Items.icon("sprites/icons/dash.png", Color("3a3a5a"), Color("d0d8ff"), "dash")


func _vfx() -> void:
	_slash_arc("sprites/vfx/slash_arc.png", Color(1.0, 0.72, 0.3), Color(1.0, 1.0, 0.92))
	_slash_arc("sprites/vfx/fire_arc.png", Color(1.0, 0.3, 0.08), Color(1.0, 0.85, 0.3))
	Items.bolt("sprites/vfx/frost_bolt.png", Vector2i(16, 16), Color(1, 1, 1), Color(0.35, 0.8, 1.0), Color("1b3a7a"))
	Items.bolt("sprites/vfx/arcane_bolt.png", Vector2i(12, 8), Color(1, 0.95, 1), Color(0.7, 0.45, 1.0), Color("3a1a6a"))
	Items.round_shot("sprites/vfx/fireball.png", 14, Color("fff0a0"), Color("ff6a1a"))
	Items.round_shot("sprites/vfx/ember_shot.png", 10, Color("ffe080"), Color("e0401a"))
	Items.round_shot("sprites/vfx/dark_orb.png", 14, Color("ffb080"), Color("8a1a3a"))
	Items.arrow("sprites/vfx/arrow.png", Color("a07a4a"), Color("d8dce8"))
	Items.arrow("sprites/vfx/bone_arrow.png", Color("d0c8b0"), Color("5ab0ff"))
	Items.arrow("sprites/vfx/poison_arrow.png", Color("6a4a8a"), Color("a0ff60"))
	Items.arrow("sprites/vfx/lightning_arrow.png", Color("8a8a3a"), Color("fff080"))


func _slash_arc(path: String, inner: Color, outer: Color) -> void:
	var img := P.new_image(Vector2i(48, 48))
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
			var alpha := snappedf(pow(1.0 - angle / max_angle, 0.6) * (0.35 + 0.65 * t), 0.25)
			if alpha <= 0.0:
				continue
			var color := inner.lerp(outer, t)
			color.a = alpha
			img.set_pixel(x, y, color)
	P.save(img, path)


func _shadow(path: String) -> void:
	var img := P.new_image(Vector2i(16, 6))
	P.ellipse(img, 8, 3, 7, 2, Color(0, 0, 0, 0.35))
	P.save(img, path)
