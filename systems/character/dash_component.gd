class_name DashComponent
extends Node
## Lướt né: đẩy nhân vật đi nhanh theo 1 hướng trong thời gian ngắn + bất tử (qua HurtboxComponent).
## Thông số lấy từ CharacterData (nhóm "Dash"). Player gọi try_dash() và đọc get_velocity().

signal dash_started(direction: Vector2)

@export var hurtbox: HurtboxComponent
## true cho Player: phát EventBus.dash_cooldown_changed cho HUD.
@export var report_cooldown := true

var speed := 0.0
var duration := 0.0
var cooldown := 0.0
var invincibility := 0.0

var _time_left := 0.0
var _cooldown_left := 0.0
var _direction := Vector2.ZERO


func setup(data: CharacterData) -> void:
	speed = data.dash_speed
	duration = data.dash_duration
	cooldown = data.dash_cooldown
	invincibility = data.dash_invincibility


func is_dashing() -> bool:
	return _time_left > 0.0


func is_ready() -> bool:
	return _cooldown_left <= 0.0 and not is_dashing()


## Bắt đầu lướt theo [param direction]. Trả về false nếu đang hồi chiêu.
func try_dash(direction: Vector2) -> bool:
	if not is_ready() or direction.is_zero_approx() or duration <= 0.0:
		return false
	_direction = direction.normalized()
	_time_left = duration
	_cooldown_left = cooldown
	if hurtbox:
		hurtbox.grant_invincibility(invincibility)
	dash_started.emit(_direction)
	return true


## Vận tốc lướt hiện tại (Vector2.ZERO nếu không lướt).
func get_velocity() -> Vector2:
	return _direction * speed if is_dashing() else Vector2.ZERO


func _physics_process(delta: float) -> void:
	_time_left = maxf(0.0, _time_left - delta)
	if _cooldown_left > 0.0:
		_cooldown_left = maxf(0.0, _cooldown_left - delta)
		if report_cooldown:
			EventBus.dash_cooldown_changed.emit(_cooldown_left, cooldown)
