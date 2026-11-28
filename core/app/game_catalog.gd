class_name GameCatalog
extends Resource
## Danh sách nội dung chọn được ở menu: lớp nhân vật + bản đồ (theo thứ tự hiện) + mọi trang bị (tra theo id cho Kho đồ).
## File: data/catalog.tres. Thêm lớp/bản đồ/trang bị mới = thêm vào đây.

@export var characters: Array[CharacterData] = []
@export var arenas: Array[ArenaData] = []
## Mọi trang bị có trong game (Kho đồ lưu id → tra lại dữ liệu ở đây).
@export var items: Array[EquipmentData] = []


func find_character(id: StringName) -> CharacterData:
	for c in characters:
		if c.id == id:
			return c
	return null


func find_arena(id: StringName) -> ArenaData:
	for a in arenas:
		if a.id == id:
			return a
	return null


func find_item(id: StringName) -> EquipmentData:
	for item in items:
		if item.id == id:
			return item
	return null


## Bản đồ đã mở: thắng bản đồ yêu cầu + có vật phẩm yêu cầu trong Kho đồ.
func is_arena_open(arena: ArenaData) -> bool:
	var has_item := arena.required_item == &"" or SaveGame.owns_item(arena.required_item)
	return has_item and SaveGame.is_arena_unlocked(arena.required_arena)


## Câu giải thích điều kiện mở khoá (rỗng nếu đã mở).
func lock_reason(arena: ArenaData) -> String:
	var parts: PackedStringArray = []
	if not SaveGame.is_arena_unlocked(arena.required_arena):
		var need := find_arena(arena.required_arena)
		parts.append("thắng %s" % (need.display_name if need else String(arena.required_arena)))
	if arena.required_item != &"" and not SaveGame.owns_item(arena.required_item):
		var item := find_item(arena.required_item)
		parts.append("mang về %s" % (item.display_name if item else String(arena.required_item)))
	return "" if parts.is_empty() else "Cần: " + " + ".join(parts)


## Tên các đấu trường được mở khoá khi thắng [param arena_id].
func unlocked_by(arena_id: StringName) -> Array[String]:
	var names: Array[String] = []
	for a in arenas:
		if a.required_arena == arena_id:
			names.append(a.display_name)
	return names
