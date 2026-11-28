class_name SaveGame
extends RefCounted
## Lưu tiến trình NGOÀI trận + cài đặt vào user://save.cfg (ConfigFile). Toàn bộ là hàm static.
## Mục "arenas": đấu trường đã thắng, thời gian tốt nhất. Mục "stats": tổng số trận, số quái đã hạ.
## Mục "loot": Kho đồ — id trang bị đã mang về (chỉ khi thắng), và bộ đồ đang mặc lúc thắng (mang sang trận sau).
## Mục "settings": do GameSettings đọc/ghi.
## read_only = true (smoke test) -> không ghi file thật.

const PATH := "user://save.cfg"

static var read_only := false
static var _cfg: ConfigFile


static func get_value(section: String, key: String, default: Variant = null) -> Variant:
	return _file().get_value(section, key, default)


static func set_value(section: String, key: String, value: Variant) -> void:
	_file().set_value(section, key, value)
	if not read_only:
		_file().save(PATH)


static func is_arena_cleared(arena_id: StringName) -> bool:
	return bool(get_value("arenas", "%s_cleared" % arena_id, false))


## Thời gian thắng nhanh nhất (giây), 0 = chưa thắng.
static func best_time(arena_id: StringName) -> float:
	return float(get_value("arenas", "%s_best_time" % arena_id, 0.0))


## Đấu trường mở khi chưa cần điều kiện, hoặc đã thắng đấu trường yêu cầu.
static func is_arena_unlocked(required_arena_id: StringName) -> bool:
	return required_arena_id == &"" or is_arena_cleared(required_arena_id)


## Ghi kết quả 1 trận. Trả về { "newly_cleared": bool, "new_best": bool }.
static func record_run(arena_id: StringName, victory: bool, seconds: float, kills: int) -> Dictionary:
	var result := {"newly_cleared": false, "new_best": false}
	set_value("stats", "runs", int(get_value("stats", "runs", 0)) + 1)
	set_value("stats", "kills", int(get_value("stats", "kills", 0)) + kills)
	if victory:
		result["newly_cleared"] = not is_arena_cleared(arena_id)
		set_value("arenas", "%s_cleared" % arena_id, true)
		var best := best_time(arena_id)
		if best <= 0.0 or seconds < best:
			result["new_best"] = best > 0.0
			set_value("arenas", "%s_best_time" % arena_id, seconds)
	return result


## Id các trang bị đã mang về từ những trận thắng.
static func owned_items() -> PackedStringArray:
	return PackedStringArray(get_value("loot", "owned", PackedStringArray()))


static func owns_item(item_id: StringName) -> bool:
	return String(item_id) in owned_items()


## Thêm vào Kho đồ (bỏ trùng).
static func add_items(item_ids: PackedStringArray) -> void:
	var owned := owned_items()
	for id in item_ids:
		if not id in owned:
			owned.append(id)
	set_value("loot", "owned", owned)


## Bộ đồ mang theo: { slot (String): id trang bị (String) }.
static func loadout() -> Dictionary:
	return Dictionary(get_value("loot", "loadout", {}))


static func set_loadout(slots: Dictionary) -> void:
	set_value("loot", "loadout", slots)


static func _file() -> ConfigFile:
	if _cfg == null:
		_cfg = ConfigFile.new()
		_cfg.load(PATH)
	return _cfg
