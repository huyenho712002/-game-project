class_name DamageNumber
extends Node2D
## Số sát thương bay lên rồi mờ dần.

const RISE := 14.0
const DURATION := 0.6

@onready var _label: Label = $Label


## Chữ bay lên (tên phản ứng nguyên tố...). To hơn và bay lâu hơn số sát thương.
func show_text(text: String, color: Color) -> void:
	z_index += 1
	scale = Vector2(1.3, 1.3)
	show_amount(0.0, color)
	_label.text = text


## Số chí mạng: to hơn, vàng, có dấu "!".
func show_critical(amount: float, color: Color) -> void:
	z_index += 1
	scale = Vector2(1.5, 1.5)
	show_amount(amount, color)
	_label.text += "!"


func show_amount(amount: float, color: Color) -> void:
	_label.text = str(roundi(amount))
	_label.modulate = color
	var tween := create_tween().set_parallel()
	tween.tween_property(self, "position:y", position.y - RISE, DURATION).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_CUBIC)
	tween.tween_property(self, "modulate:a", 0.0, DURATION).set_delay(DURATION * 0.4)
	tween.chain().tween_callback(queue_free)
