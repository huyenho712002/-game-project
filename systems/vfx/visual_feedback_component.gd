class_name VisualFeedbackComponent
extends Node
## Phản hồi hình ảnh trên nhân vật/quái:
## - Nháy trắng khi trúng đòn (HealthComponent.damaged)
## - Nhuộm màu theo hiệu ứng trạng thái (StatusComponent)
## Dùng sprite.modulate. Màu gốc của quái (EnemyData.tint) đặt ở self_modulate nên không bị ghi đè.

@export var sprite: CanvasItem
@export var health: HealthComponent
@export var status: StatusComponent
@export var flash_color := Color(3.0, 3.0, 3.0)
@export var flash_time := 0.12

var _tween: Tween
var _warning := false
var _warning_time := 0.0

## Màu nhấp nháy cảnh báo (quái sắp lao tới / tung chiêu).
@export var warning_color := Color(2.2, 0.5, 0.4)


func _ready() -> void:
	if health:
		health.damaged.connect(_on_damaged)
	if status:
		status.status_added.connect(_on_status_changed)
		status.status_removed.connect(_on_status_changed)


## Bật/tắt nhấp nháy cảnh báo.
func set_warning(on: bool) -> void:
	_warning = on
	_warning_time = 0.0
	if not on and not (_tween and _tween.is_running()):
		sprite.modulate = _current_tint()


func _process(delta: float) -> void:
	if not _warning or (_tween and _tween.is_running()):
		return
	_warning_time += delta
	var pulse := (sin(_warning_time * 22.0) + 1.0) * 0.5
	sprite.modulate = _current_tint().lerp(warning_color, pulse)


func _on_damaged(_amount: float) -> void:
	if _tween:
		_tween.kill()
	sprite.modulate = flash_color
	_tween = create_tween()
	_tween.tween_property(sprite, "modulate", _current_tint(), flash_time)


func _on_status_changed(_data: StatusEffectData) -> void:
	if _tween and _tween.is_running():
		return
	sprite.modulate = _current_tint()


func _current_tint() -> Color:
	return status.get_tint() if status else Color.WHITE
