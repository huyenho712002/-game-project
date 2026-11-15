class_name AudioBuses
extends RefCounted
## Tên các kênh âm thanh (audio bus). Dùng AudioBuses.SFX ... không viết chuỗi trực tiếp.
## Kênh được tạo lúc chạy (ensure) để không phải sửa tay file bus layout.

const MASTER := &"Master"
const MUSIC := &"Music"
const SFX := &"SFX"


## Tạo kênh Music/SFX nếu chưa có (cả hai đổ vào Master).
static func ensure() -> void:
	for bus_name: StringName in [MUSIC, SFX]:
		if AudioServer.get_bus_index(bus_name) == -1:
			AudioServer.add_bus()
			var index := AudioServer.bus_count - 1
			AudioServer.set_bus_name(index, bus_name)
			AudioServer.set_bus_send(index, MASTER)


## Âm lượng 0..1 cho kênh [param bus_name].
static func set_volume(bus_name: StringName, linear: float) -> void:
	ensure()
	var index := AudioServer.get_bus_index(bus_name)
	AudioServer.set_bus_volume_db(index, linear_to_db(maxf(linear, 0.0001)))
	AudioServer.set_bus_mute(index, linear <= 0.001)
