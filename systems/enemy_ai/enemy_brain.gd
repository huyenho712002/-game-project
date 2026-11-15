class_name EnemyBrain
extends Node
## Lớp gốc "bộ não" của quái: quyết định quái muốn đi đâu.
## Brain KHÔNG trực tiếp di chuyển, gây sát thương hay đổi animation — chỉ trả về vận tốc mong muốn.
## Hành vi mới (bắn xa, lao tới, boss nhiều pha...) = tạo brain mới kế thừa lớp này.

## Quái sở hữu brain này (Enemy gán trước add_child).
var body: Enemy


func get_desired_velocity(_delta: float) -> Vector2:
	return Vector2.ZERO


func find_player() -> Node2D:
	return get_tree().get_first_node_in_group(Groups.PLAYER) as Node2D
