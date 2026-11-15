extends RefCounted
## Nhạc nền placeholder: bass + hợp âm tối + trống đơn giản, lặp được.

var rate := 22050
var _rng := RandomNumberGenerator.new()


func _init(sample_rate: int) -> void:
	rate = sample_rate
	_rng.seed = 99


static func midi_hz(note: float) -> float:
	return 440.0 * pow(2.0, (note - 69.0) / 12.0)


## bpm: nhịp; roots: nốt gốc (MIDI) mỗi ô nhịp (hợp âm thứ); drums: có trống; bars_per_root: số phách mỗi hợp âm.
func track(bpm: float, roots: Array, drums: bool, beats_per_root: int) -> PackedFloat32Array:
	var beat := 60.0 / bpm
	var total_beats := roots.size() * beats_per_root * 2
	var length := total_beats * beat
	var out := PackedFloat32Array()
	out.resize(int(length * rate))
	var phases := [0.0, 0.0, 0.0, 0.0]
	var noise := 0.0
	for i in out.size():
		var t := float(i) / rate
		var beat_index := int(t / beat)
		var root: float = roots[(beat_index / beats_per_root) % roots.size()]
		var in_beat := fmod(t, beat)
		# Pad hợp âm thứ (gốc, quãng 3 thứ, quãng 5) — sóng tam giác nhẹ
		var notes := [root, root + 3.0, root + 7.0]
		var pad := 0.0
		for k in 3:
			phases[k] += midi_hz(notes[k]) / rate
			pad += (1.0 - 4.0 * absf(fposmod(phases[k], 1.0) - 0.5))
		pad *= 0.06
		# Bass mỗi phách
		phases[3] += midi_hz(root - 12.0) / rate
		var bass := sin(fposmod(phases[3], 1.0) * TAU) * pow(maxf(0.0, 1.0 - in_beat / beat), 1.5) * 0.3
		var sample := pad + bass
		if drums:
			var kick := sin(TAU * 55.0 * in_beat * (1.0 + 2.0 * maxf(0.0, 0.05 - in_beat))) * pow(maxf(0.0, 1.0 - in_beat / 0.18), 3.0) * 0.5
			var half := fmod(t, beat / 2.0)
			noise += 0.5 * (_rng.randf_range(-1.0, 1.0) - noise)
			var hat := noise * pow(maxf(0.0, 1.0 - half / 0.04), 2.0) * 0.08
			var snare := 0.0
			if beat_index % 2 == 1:
				snare = _rng.randf_range(-1.0, 1.0) * pow(maxf(0.0, 1.0 - in_beat / 0.12), 2.0) * 0.18
			sample += kick + hat + snare
		out[i] = sample
	# Fade đầu/cuối rất ngắn để lặp không bị "tách"
	var fade := int(0.01 * rate)
	for i in fade:
		out[i] *= float(i) / fade
		out[out.size() - 1 - i] *= float(i) / fade
	return out
