extends SceneTree
## Tạo âm thanh PLACEHOLDER (.wav) bằng tổng hợp sóng — giống art tạm.
## Thay bằng âm thanh thật: GIỮ NGUYÊN tên file trong assets/audio/.
##
## Chạy (trong thư mục project), rồi chạy --import:
##   D:\Tools\Godot\Godot_v4.7.2-stable_win64.exe --headless --path . --script res://tools/generate_placeholder_sfx.gd
## CẢNH BÁO: ghi đè file cùng tên. Không chạy lại sau khi đã có âm thanh thật.

const RATE := 22050
const Synth := preload("res://tools/placeholder_sfx/synth.gd")
const Music := preload("res://tools/placeholder_sfx/music.gd")


func _init() -> void:
	DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path("res://assets/audio/sfx"))
	DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path("res://assets/audio/music"))
	var s := Synth.new(RATE)
	_save("sfx/slash", s.noise_burst(0.12, 0.6, 3200.0))
	_save("sfx/frost", s.mix([s.sweep(0.28, 1400.0, 500.0, "sine", 0.4), s.sparkle(0.28, 0.25)]))
	_save("sfx/fire", s.mix([s.noise_burst(0.4, 0.5, 900.0), s.sweep(0.4, 180.0, 80.0, "saw", 0.25)]))
	_save("sfx/lightning", s.crackle(0.32, 0.7))
	_save("sfx/arcane", s.sweep(0.16, 900.0, 1600.0, "triangle", 0.45))
	_save("sfx/arrow", s.noise_burst(0.09, 0.5, 5000.0))
	_save("sfx/slam", s.mix([s.sweep(0.35, 120.0, 40.0, "sine", 0.8), s.noise_burst(0.3, 0.45, 600.0)]))
	_save("sfx/hit", s.mix([s.sweep(0.08, 160.0, 60.0, "sine", 0.7), s.noise_burst(0.05, 0.35, 2500.0)]))
	_save("sfx/player_hurt", s.sweep(0.22, 260.0, 110.0, "square", 0.4))
	_save("sfx/enemy_death", s.mix([s.noise_burst(0.3, 0.45, 1200.0), s.sweep(0.3, 300.0, 60.0, "triangle", 0.4)]))
	_save("sfx/level_up", s.arpeggio([523.3, 659.3, 784.0, 1046.5], 0.09, "square", 0.3))
	_save("sfx/pickup_exp", s.sweep(0.06, 900.0, 1400.0, "sine", 0.35))
	_save("sfx/pickup_heal", s.arpeggio([440.0, 660.0], 0.09, "sine", 0.4))
	_save("sfx/pickup_item", s.arpeggio([523.3, 784.0, 1046.5, 1568.0], 0.07, "triangle", 0.4))
	_save("sfx/dash", s.whoosh(0.18, 0.5))
	_save("sfx/wave_start", s.mix([s.sweep(0.6, 90.0, 55.0, "sine", 0.8), s.tone(0.9, 220.0, "triangle", 0.15, 0.6)]))
	_save("sfx/victory", s.arpeggio([392.0, 523.3, 659.3, 784.0, 1046.5], 0.16, "square", 0.3))
	_save("sfx/defeat", s.arpeggio([392.0, 349.2, 311.1, 233.1], 0.28, "triangle", 0.4))
	_save("sfx/ui_click", s.sweep(0.035, 1200.0, 900.0, "square", 0.2))
	_save("sfx/explosion", s.mix([s.noise_burst(0.7, 0.8, 500.0), s.sweep(0.6, 100.0, 30.0, "sine", 0.7)]))
	_save("sfx/reaction", s.arpeggio([880.0, 1318.5, 1760.0], 0.05, "sine", 0.35))
	_save("sfx/boss_roar", s.mix([s.sweep(1.0, 110.0, 55.0, "saw", 0.5), s.noise_burst(1.0, 0.25, 400.0)]))
	_save("sfx/enemy_shoot", s.sweep(0.1, 700.0, 300.0, "triangle", 0.3))
	var m := Music.new(RATE)
	_save("music/menu", m.track(60.0, [57.0, 53.0, 48.0, 52.0], false, 4))
	_save("music/battle", m.track(100.0, [45.0, 45.0, 41.0, 43.0], true, 4))
	_save("music/boss", m.track(140.0, [40.0, 41.0, 40.0, 46.0], true, 4))
	print("Placeholder sfx generated.")
	quit()


func _save(name: String, samples: PackedFloat32Array) -> void:
	var data := PackedByteArray()
	data.resize(samples.size() * 2)
	for i in samples.size():
		data.encode_s16(i * 2, int(clampf(samples[i], -1.0, 1.0) * 32000.0))
	var wav := AudioStreamWAV.new()
	wav.format = AudioStreamWAV.FORMAT_16_BITS
	wav.mix_rate = RATE
	wav.stereo = false
	wav.data = data
	var err := wav.save_to_wav("res://assets/audio/%s.wav" % name)
	if err != OK:
		push_error("Không lưu được %s (lỗi %d)" % [name, err])
