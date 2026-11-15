class_name SaveGame
extends RefCounted
## Lưu tiến trình NGOÀI trận + cài đặt vào user://save.cfg (ConfigFile). Toàn bộ là hàm static.
## Mục "arenas": đấu trường đã thắng, thời gian tốt nhất. Mục "stats": tổng số trận, số quái đã hạ.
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


static func _file() -> ConfigFile:
	if _cfg == null:
		_cfg = ConfigFile.new()
		_cfg.load(PATH)
	return _cfg
