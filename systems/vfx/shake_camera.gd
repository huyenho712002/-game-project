class_name ShakeCamera
extends Camera2D
## Camera có rung màn hình. Nghe EventBus.camera_shake_requested (do GameFeel phát).
## Rung = dịch offset ngẫu nhiên, giảm dần về 0 trong [duration] giây.

var _strength := 0.0
var _duration := 0.0
var _time_left := 0.0


func _ready() -> void:
	EventBus.camera_shake_requested.connect(shake)


func shake(strength: float, duration: float) -> void:
	if strength <= 0.0 or duration <= 0.0:
		return
	# Lấy cú rung mạnh hơn, không cộng dồn vô hạn.
	if strength >= _strength * (_time_left / maxf(_duration, 0.001)):
		_strength = strength
		_duration = duration
		_time_left = duration


func _process(delta: float) -> void:
	if _time_left <= 0.0:
		offset = Vector2.ZERO
		return
	_time_left = maxf(0.0, _time_left - delta)
	var k := _time_left / _duration
	offset = Vector2(randf_range(-1.0, 1.0), randf_range(-1.0, 1.0)) * _strength * k * k
