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


func _ready() -> void:
	if health:
		health.damaged.connect(_on_damaged)
	if status:
		status.status_added.connect(_on_status_changed)
		status.status_removed.connect(_on_status_changed)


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
