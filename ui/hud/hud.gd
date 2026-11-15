extends CanvasLayer
## HUD — CHỈ nhận dữ liệu qua EventBus. Không tham chiếu trực tiếp Player/Enemy/System.

const SKILL_SLOT := 1

@onready var _health_bar: ProgressBar = %HealthBar
@onready var _health_label: Label = %HealthLabel
@onready var _wave_label: Label = %WaveLabel
@onready var _level_label: Label = %LevelLabel
@onready var _skill_label: Label = %SkillLabel
@onready var _exp_bar: ProgressBar = %ExpBar


func _ready() -> void:
	EventBus.player_health_changed.connect(_on_player_health_changed)
	EventBus.exp_changed.connect(_on_exp_changed)
	EventBus.wave_started.connect(_on_wave_started)
	EventBus.skill_cooldown_changed.connect(_on_skill_cooldown_changed)
	_wave_label.text = "Chuẩn bị..."
	_skill_label.text = "Kỹ năng [Q / Chuột phải]: sẵn sàng"


func _on_player_health_changed(current: float, maximum: float) -> void:
	_health_bar.max_value = maximum
	_health_bar.value = current
	_health_label.text = "HP %d / %d" % [ceili(current), roundi(maximum)]


func _on_exp_changed(current: int, required: int, level: int) -> void:
	_exp_bar.max_value = required
	_exp_bar.value = current
	_level_label.text = "Cấp %d" % level


func _on_wave_started(wave_number: int, total_waves: int) -> void:
	_wave_label.text = "Đợt %d / %d" % [wave_number, total_waves]


func _on_skill_cooldown_changed(slot: int, remaining: float, _total: float) -> void:
	if slot != SKILL_SLOT:
		return
	if remaining <= 0.0:
		_skill_label.text = "Kỹ năng [Q / Chuột phải]: sẵn sàng"
	else:
		_skill_label.text = "Kỹ năng [Q / Chuột phải]: %.1fs" % remaining
