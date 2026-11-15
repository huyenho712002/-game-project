class_name GameCatalog
extends Resource
## Danh sách nội dung chọn được ở menu: lớp nhân vật + đấu trường (theo thứ tự hiện).
## File: data/catalog.tres. Thêm lớp/đấu trường mới = thêm vào đây.

@export var characters: Array[CharacterData] = []
@export var arenas: Array[ArenaData] = []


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


## Tên các đấu trường được mở khoá khi thắng [param arena_id].
func unlocked_by(arena_id: StringName) -> Array[String]:
	var names: Array[String] = []
	for a in arenas:
		if a.required_arena == arena_id:
			names.append(a.display_name)
	return names
