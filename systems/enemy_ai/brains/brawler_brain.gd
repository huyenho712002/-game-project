class_name BrawlerBrain
extends EnemyBrain
## Quái đánh tay đôi kiểu beat'em up: đi vào CÙNG HÀNG (cùng độ sâu y) với người chơi, đứng ở phía mình đang đứng,
## khi đủ gần thì nhấp nháy báo trước (windup) rồi ra kỹ năng slot 0 theo hướng ngang. Né được bằng nhảy/lướt/đi lệch hàng.

## Đánh khi cách người chơi theo chiều ngang <= khoảng này (px).
@export var attack_range := 55.0
## Lệch hàng (độ sâu y) tối đa vẫn ra đòn (px).
@export var lane_tolerance := 16.0
## Thời gian báo trước trước khi chém (giây).
@export var windup := 0.45

var _windup_left := -1.0
var _side := 0.0


func get_desired_velocity(delta: float) -> Vector2:
	var player := find_player()
	if player == null:
		return Vector2.ZERO
	var to_player := player.global_position - body.global_position
	if _windup_left >= 0.0:
		_windup_left -= delta
		if _windup_left < 0.0:
			body.set_warning(false)
			body.cast_skill(0, Vector2(signf(to_player.x) if to_player.x != 0.0 else 1.0, 0.0), player.global_position)
		return Vector2.ZERO
	if to_player.length() > body.data.aggro_range:
		return Vector2.ZERO
	if _side == 0.0 or absf(to_player.x) > attack_range * 2.0:
		_side = -signf(to_player.x) if to_player.x != 0.0 else 1.0
	if absf(to_player.x) <= attack_range and absf(to_player.y) <= lane_tolerance and body.is_skill_ready(0):
		_windup_left = windup
		body.set_warning(true)
		return Vector2.ZERO
	var target := player.global_position + Vector2(_side * attack_range * 0.75, 0.0)
	var move := target - body.global_position
	if move.length() < 3.0:
		return Vector2.ZERO
	return move.normalized() * body.stats.get_stat(StatIds.MOVE_SPEED)
