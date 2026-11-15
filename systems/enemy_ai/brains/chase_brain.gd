class_name ChaseBrain
extends EnemyBrain
## Đuổi thẳng tới người chơi khi trong tầm aggro.

## Dừng lại khi đã đủ gần (px) để không rung lắc chồng lên người chơi.
@export var stop_distance := 4.0


func get_desired_velocity(_delta: float) -> Vector2:
	var player := find_player()
	if player == null:
		return Vector2.ZERO
	var to_player := player.global_position - body.global_position
	var distance := to_player.length()
	if distance > body.data.aggro_range or distance < stop_distance:
		return Vector2.ZERO
	return to_player / distance * body.stats.get_stat(StatIds.MOVE_SPEED)
