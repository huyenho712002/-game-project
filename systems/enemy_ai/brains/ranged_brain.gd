class_name RangedBrain
extends EnemyBrain
## Quái bắn xa: giữ khoảng cách [min_distance..max_distance] với người chơi, đi ngang (strafe),
## bắn kỹ năng slot 0 khi trong tầm [attack_range].

@export var min_distance := 110.0
@export var max_distance := 190.0
@export var attack_range := 260.0
## Tỉ lệ tốc độ khi đi ngang quanh người chơi.
@export var strafe_ratio := 0.45

var _strafe_sign := 1.0
var _strafe_timer := 0.0


func _ready() -> void:
	_strafe_sign = 1.0 if randf() < 0.5 else -1.0


func get_desired_velocity(delta: float) -> Vector2:
	var player := find_player()
	if player == null:
		return Vector2.ZERO
	var to_player := player.global_position - body.global_position
	var distance := to_player.length()
	if distance > body.data.aggro_range:
		return Vector2.ZERO
	var dir := to_player / maxf(distance, 0.001)
	if distance <= attack_range and body.is_skill_ready(0):
		body.cast_skill(0, dir, player.global_position)

	_strafe_timer -= delta
	if _strafe_timer <= 0.0:
		_strafe_timer = randf_range(1.2, 2.5)
		_strafe_sign *= -1.0
	var speed := body.stats.get_stat(StatIds.MOVE_SPEED)
	if distance > max_distance:
		return dir * speed
	if distance < min_distance:
		return -dir * speed
	return dir.orthogonal() * _strafe_sign * speed * strafe_ratio
