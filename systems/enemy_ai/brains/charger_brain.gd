class_name ChargerBrain
extends EnemyBrain
## Quái lao tới: đuổi theo -> vào tầm thì đứng lại nhấp nháy cảnh báo -> lao thẳng theo hướng đã khoá
## -> nghỉ một lúc. Sát thương gây bằng ContactHitbox của Enemy.

enum State { CHASE, WINDUP, CHARGE, RECOVER }

@export var trigger_range := 140.0
@export var windup_time := 0.6
@export var charge_speed := 310.0
@export var charge_time := 0.45
@export var recover_time := 0.8

var _state := State.CHASE
var _time_left := 0.0
var _charge_dir := Vector2.ZERO


func get_desired_velocity(delta: float) -> Vector2:
	var player := find_player()
	_time_left -= delta
	match _state:
		State.CHASE:
			if player == null:
				return Vector2.ZERO
			var to_player := player.global_position - body.global_position
			var distance := to_player.length()
			if distance > body.data.aggro_range:
				return Vector2.ZERO
			if distance <= trigger_range:
				_enter(State.WINDUP, windup_time)
				_charge_dir = to_player / maxf(distance, 0.001)
				body.set_warning(true)
				return Vector2.ZERO
			return to_player / distance * body.stats.get_stat(StatIds.MOVE_SPEED)
		State.WINDUP:
			if player:
				_charge_dir = (player.global_position - body.global_position).normalized()
			if _time_left <= 0.0:
				body.set_warning(false)
				_enter(State.CHARGE, charge_time)
			return Vector2.ZERO
		State.CHARGE:
			if _time_left <= 0.0:
				_enter(State.RECOVER, recover_time)
			return _charge_dir * charge_speed
		_:
			if _time_left <= 0.0:
				_enter(State.CHASE, 0.0)
			return Vector2.ZERO


func _enter(state: State, duration: float) -> void:
	_state = state
	_time_left = duration
