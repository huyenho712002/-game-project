class_name GameSettings
extends RefCounted
## Cài đặt người chơi: âm lượng, toàn màn hình, rung màn hình. Lưu qua SaveGame (mục "settings").
## Đổi cài đặt -> gọi set_value() -> tự áp dụng + phát EventBus.settings_changed.

const MASTER_VOLUME := "master_volume"
const MUSIC_VOLUME := "music_volume"
const SFX_VOLUME := "sfx_volume"
const FULLSCREEN := "fullscreen"
const SCREEN_SHAKE := "screen_shake"

const DEFAULTS := {
	MASTER_VOLUME: 0.8,
	MUSIC_VOLUME: 0.7,
	SFX_VOLUME: 0.8,
	FULLSCREEN: true,  # 1920×1080 = đúng ×2 của 960×540 → pixel sắc nét
	SCREEN_SHAKE: true,
}


static func get_value(key: String) -> Variant:
	return SaveGame.get_value("settings", key, DEFAULTS.get(key))


static func set_value(key: String, value: Variant) -> void:
	SaveGame.set_value("settings", key, value)
	apply()
	EventBus.settings_changed.emit()


## Áp toàn bộ cài đặt (gọi lúc khởi động).
static func apply() -> void:
	AudioBuses.set_volume(AudioBuses.MASTER, float(get_value(MASTER_VOLUME)))
	AudioBuses.set_volume(AudioBuses.MUSIC, float(get_value(MUSIC_VOLUME)))
	AudioBuses.set_volume(AudioBuses.SFX, float(get_value(SFX_VOLUME)))
	if DisplayServer.get_name() != "headless":
		var mode := DisplayServer.WINDOW_MODE_FULLSCREEN if bool(get_value(FULLSCREEN)) else DisplayServer.WINDOW_MODE_WINDOWED
		if DisplayServer.window_get_mode() != mode:
			DisplayServer.window_set_mode(mode)
