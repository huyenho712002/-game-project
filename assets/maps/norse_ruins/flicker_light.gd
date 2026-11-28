extends PointLight2D
## Đèn lửa / rune: độ sáng dao động nhẹ (lửa bập bùng hoặc rune "thở").
@export var amount := 0.25
@export var speed := 7.0

var _base := 1.0
var _seed := 0.0


func _ready() -> void:
	_base = energy
	_seed = randf() * 100.0


func _process(_delta: float) -> void:
	var t := Time.get_ticks_msec() / 1000.0 * speed + _seed
	energy = _base * (1.0 + amount * (0.6 * sin(t) + 0.4 * sin(t * 2.7 + 1.3)))
