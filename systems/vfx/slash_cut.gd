extends Node2D
## Vết cắt: một đường sáng mảnh vạch ngang mục tiêu khi bị chém — loé ra rất nhanh, giữ một nhịp rồi mảnh dần và tắt.
## Spawn qua EventBus.vfx_requested (impact_vfx của kỹ năng). Góc = hướng chém, cộng lệch ngẫu nhiên cho tự nhiên.

## Thời gian vạch ra / giữ / tắt (giây).
const DRAW_TIME := 0.05
const HOLD_TIME := 0.06
const FADE_TIME := 0.2
## Lệch góc ngẫu nhiên tối đa (radian) so với vuông góc hướng chém.
const ANGLE_JITTER := 0.6

@onready var _sprite: Sprite2D = $Sprite2D
@onready var _spark: CPUParticles2D = $Spark


func _ready() -> void:
	rotation += PI / 2.0 + randf_range(-ANGLE_JITTER, ANGLE_JITTER)
	_spark.emitting = true
	_sprite.scale = Vector2(0.0, 1.4)
	var tween := create_tween()
	tween.tween_property(_sprite, "scale", Vector2(1.0, 1.0), DRAW_TIME).set_ease(Tween.EASE_OUT)
	tween.tween_interval(HOLD_TIME)
	tween.set_parallel()
	tween.tween_property(_sprite, "scale:y", 0.0, FADE_TIME).set_ease(Tween.EASE_IN)
	tween.tween_property(_sprite, "modulate:a", 0.0, FADE_TIME)
	tween.chain().tween_callback(queue_free)
