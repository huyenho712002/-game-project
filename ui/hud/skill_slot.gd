class_name SkillSlot
extends Control
## Một ô trên thanh kỹ năng: biểu tượng + phím tắt + lớp tối hồi chiêu + số giây còn lại.

const SIZE := Vector2(24, 24)
const BG := Color(0.06, 0.05, 0.08, 0.9)
const BORDER := Color(0.35, 0.28, 0.45)
const BORDER_READY := Color(0.85, 0.7, 1.0)
const COOLDOWN_SHADE := Color(0.0, 0.0, 0.0, 0.7)

var icon: Texture2D
var short_name := ""

var _ratio := 0.0
var _key_label: Label
var _time_label: Label
var _flash := 0.0


func setup(slot_icon: Texture2D, display_name: String, key_text: String) -> void:
	icon = slot_icon
	short_name = display_name.left(2)
	custom_minimum_size = SIZE
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	tooltip_text = display_name
	_key_label = _make_label(key_text, 7, HORIZONTAL_ALIGNMENT_RIGHT, VERTICAL_ALIGNMENT_BOTTOM)
	_time_label = _make_label("", 9, HORIZONTAL_ALIGNMENT_CENTER, VERTICAL_ALIGNMENT_CENTER)
	queue_redraw()


func set_cooldown(remaining: float, total: float) -> void:
	var was_cooling := _ratio > 0.0
	_ratio = clampf(remaining / total, 0.0, 1.0) if total > 0.0 else 0.0
	_time_label.text = "" if remaining <= 0.0 else ("%.1f" % remaining if remaining < 10.0 else str(ceili(remaining)))
	if was_cooling and _ratio <= 0.0:
		_flash = 1.0
	queue_redraw()


func _process(delta: float) -> void:
	if _flash > 0.0:
		_flash = maxf(0.0, _flash - delta * 4.0)
		queue_redraw()


func _draw() -> void:
	var r := Rect2(Vector2.ZERO, size)
	draw_rect(r, BG)
	if icon:
		draw_texture_rect(icon, Rect2((size - Vector2(16, 16)) / 2.0, Vector2(16, 16)), false)
	elif short_name != "":
		draw_string(get_theme_default_font(), Vector2(4, 15), short_name, HORIZONTAL_ALIGNMENT_LEFT, -1, 9)
	if _ratio > 0.0:
		draw_rect(Rect2(0, 0, size.x, size.y * _ratio), COOLDOWN_SHADE)
	var border := BORDER.lerp(BORDER_READY, _flash) if _ratio <= 0.0 else BORDER
	draw_rect(r, border, false, 1.0)
	if _flash > 0.0:
		draw_rect(r, Color(1, 1, 1, 0.35 * _flash))


func _make_label(text: String, font_size: int, h: HorizontalAlignment, v: VerticalAlignment) -> Label:
	var label := Label.new()
	label.text = text
	label.horizontal_alignment = h
	label.vertical_alignment = v
	label.add_theme_font_size_override("font_size", font_size)
	label.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	label.offset_right = -1
	label.offset_bottom = 1
	label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(label)
	return label
