extends RefCounted
## Bộ tổng hợp âm thanh đơn giản cho tools/generate_placeholder_sfx.gd.
## Mọi hàm trả về PackedFloat32Array (mẫu -1..1, mono).

var rate := 22050
var _rng := RandomNumberGenerator.new()


func _init(sample_rate: int) -> void:
	rate = sample_rate
	_rng.seed = 2024


func osc(shape: String, phase: float) -> float:
	var p := fposmod(phase, 1.0)
	match shape:
		"square":
			return 1.0 if p < 0.5 else -1.0
		"saw":
			return p * 2.0 - 1.0
		"triangle":
			return 1.0 - 4.0 * absf(p - 0.5)
		_:
			return sin(p * TAU)


## Bao âm: tấn công nhanh rồi tắt dần (mũ [param curve]).
func env(t: float, length: float, attack: float = 0.005, curve: float = 2.0) -> float:
	if t < attack:
		return t / attack
	return pow(clampf(1.0 - (t - attack) / maxf(0.001, length - attack), 0.0, 1.0), curve)


func tone(length: float, freq: float, shape: String, volume: float, release_curve: float = 2.0) -> PackedFloat32Array:
	var out := PackedFloat32Array()
	out.resize(int(length * rate))
	for i in out.size():
		var t := float(i) / rate
		out[i] = osc(shape, freq * t) * env(t, length, 0.01, release_curve) * volume
	return out


func sweep(length: float, from_hz: float, to_hz: float, shape: String, volume: float) -> PackedFloat32Array:
	var out := PackedFloat32Array()
	out.resize(int(length * rate))
	var phase := 0.0
	for i in out.size():
		var t := float(i) / rate
		var f := lerpf(from_hz, to_hz, t / length)
		phase += f / rate
		out[i] = osc(shape, phase) * env(t, length) * volume
	return out


## Nhiễu trắng lọc thông thấp đơn giản (cutoff càng thấp càng trầm).
func noise_burst(length: float, volume: float, cutoff_hz: float) -> PackedFloat32Array:
	var out := PackedFloat32Array()
	out.resize(int(length * rate))
	var a := clampf(cutoff_hz / rate * TAU, 0.01, 1.0)
	var y := 0.0
	for i in out.size():
		var t := float(i) / rate
		y += a * (_rng.randf_range(-1.0, 1.0) - y)
		out[i] = y * env(t, length, 0.002, 1.5) * volume * 2.0
	return out


func crackle(length: float, volume: float) -> PackedFloat32Array:
	var out := PackedFloat32Array()
	out.resize(int(length * rate))
	var gate := 0.0
	for i in out.size():
		var t := float(i) / rate
		if i % 220 == 0:
			gate = 1.0 if _rng.randf() < 0.6 else 0.15
		out[i] = _rng.randf_range(-1.0, 1.0) * gate * env(t, length, 0.002, 1.2) * volume
	return out


func sparkle(length: float, volume: float) -> PackedFloat32Array:
	var out := PackedFloat32Array()
	out.resize(int(length * rate))
	for k in 6:
		var start := int(_rng.randf_range(0.0, length * 0.7) * rate)
		var freq := _rng.randf_range(2000.0, 4000.0)
		for i in int(0.04 * rate):
			if start + i < out.size():
				var t := float(i) / rate
				out[start + i] += sin(freq * t * TAU) * env(t, 0.04) * volume
	return out


func whoosh(length: float, volume: float) -> PackedFloat32Array:
	var out := PackedFloat32Array()
	out.resize(int(length * rate))
	var y := 0.0
	for i in out.size():
		var t := float(i) / rate
		var shape := sin(PI * t / length)
		var a := lerpf(0.05, 0.4, shape)
		y += a * (_rng.randf_range(-1.0, 1.0) - y)
		out[i] = y * shape * volume * 2.0
	return out


func arpeggio(freqs: Array, note_length: float, shape: String, volume: float) -> PackedFloat32Array:
	var parts: Array[PackedFloat32Array] = []
	for f: float in freqs:
		parts.append(tone(note_length * 1.6, f, shape, volume))
	var out := PackedFloat32Array()
	out.resize(int((note_length * (freqs.size() - 1) + note_length * 1.6) * rate))
	for k in parts.size():
		var offset := int(k * note_length * rate)
		for i in parts[k].size():
			if offset + i < out.size():
				out[offset + i] += parts[k][i]
	return out


## Cộng nhiều âm (độ dài theo âm dài nhất).
func mix(layers: Array) -> PackedFloat32Array:
	var length := 0
	for layer: PackedFloat32Array in layers:
		length = maxi(length, layer.size())
	var out := PackedFloat32Array()
	out.resize(length)
	for layer: PackedFloat32Array in layers:
		for i in layer.size():
			out[i] += layer[i]
	return out
