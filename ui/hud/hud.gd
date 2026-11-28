extends CanvasLayer
## HUD — CHỈ nhận dữ liệu qua EventBus. Không tham chiếu trực tiếp Player/Enemy/System.
## Thanh máu, EXP, cấp, đợt, thanh kỹ năng, thanh máu boss, dòng thông báo (nhặt đồ, pha boss).

const TOAST_TIME := 2.2

@onready var _health_bar: ProgressBar = %HealthBar
@onready var _health_label: Label = %HealthLabel
@onready var _wave_label: Label = %WaveLabel
@onready var _level_label: Label = %LevelLabel
@onready var _skill_bar: SkillBar = %SkillBar
@onready var _exp_bar: ProgressBar = %ExpBar
@onready var _boss_box: Control = %BossBox
@onready var _boss_name: Label = %BossName
@onready var _boss_bar: ProgressBar = %BossBar
@onready var _toast: Label = %Toast
@onready var _toast_box: Control = %ToastBox

var _boss_title := ""
## Màn cuộn ngang: mũi tên "TIẾN LÊN" nhấp nháy ở mép phải khi được đi tiếp.
var _go_label: Label
var _go_time := 0.0
var _toast_tween: Tween


func _ready() -> void:
	EventBus.player_health_changed.connect(_on_player_health_changed)
	EventBus.exp_changed.connect(_on_exp_changed)
	EventBus.wave_started.connect(_on_wave_started)
	EventBus.player_skills_changed.connect(_skill_bar.build)
	EventBus.skill_cooldown_changed.connect(_skill_bar.set_cooldown)
	EventBus.dash_cooldown_changed.connect(_skill_bar.set_dash_cooldown)
	EventBus.boss_spawned.connect(_on_boss_spawned)
	EventBus.boss_health_changed.connect(_on_boss_health_changed)
	EventBus.boss_phase_changed.connect(_on_boss_phase_changed)
	EventBus.boss_defeated.connect(func() -> void: _boss_box.visible = false)
	EventBus.player_equipment_changed.connect(_on_player_equipment_changed)
	EventBus.toast_requested.connect(show_toast)
	_wave_label.text = "CHUẨN BỊ"
	EventBus.stage_gate_changed.connect(func(open: bool) -> void: _go_label.visible = open)
	_go_label = Label.new()
	_go_label.text = "TIẾN LÊN ➜"
	_go_label.theme_type_variation = &"TitleLabel"
	_go_label.add_theme_font_size_override("font_size", 32)
	_go_label.set_anchors_and_offsets_preset(Control.PRESET_CENTER_RIGHT)
	_go_label.offset_left = -190.0
	_go_label.offset_right = -16.0
	_go_label.visible = false
	add_child(_go_label)


func _process(delta: float) -> void:
	if _go_label.visible:
		_go_time += delta
		_go_label.modulate.a = 0.45 + 0.55 * absf(sin(_go_time * 3.0))


func show_toast(text: String) -> void:
	_toast.text = text
	if _toast_tween:
		_toast_tween.kill()
	_toast_box.modulate.a = 1.0
	_toast_tween = create_tween()
	_toast_tween.tween_interval(TOAST_TIME)
	_toast_tween.tween_property(_toast_box, "modulate:a", 0.0, 0.5)


func _on_player_health_changed(current: float, maximum: float) -> void:
	_health_bar.max_value = maximum
	_health_bar.value = current
	_health_label.text = "HP %d / %d" % [ceili(current), roundi(maximum)]


func _on_exp_changed(current: int, required: int, level: int) -> void:
	_exp_bar.max_value = required
	_exp_bar.value = current
	_level_label.text = "Cấp %d" % level


func _on_wave_started(wave_number: int, total_waves: int) -> void:
	_wave_label.text = "ĐỢT %d / %d" % [wave_number, total_waves]


func _on_boss_spawned(boss_name: String, max_hp: float) -> void:
	_boss_title = boss_name
	_boss_name.text = boss_name
	_boss_bar.max_value = max_hp
	_boss_bar.value = max_hp
	_boss_box.visible = true
	show_toast("%s xuất hiện!" % boss_name)


func _on_boss_health_changed(current: float, maximum: float) -> void:
	_boss_bar.max_value = maximum
	_boss_bar.value = current


func _on_boss_phase_changed(phase_index: int, phase_name: String) -> void:
	_boss_name.text = "%s — %s" % [_boss_title, phase_name]
	if phase_index > 0:
		show_toast(phase_name.to_upper() + "!")


func _on_player_equipment_changed(_slot: String, item_name: String) -> void:
	if item_name != "":
		show_toast("Nhận trang bị: %s" % item_name)
