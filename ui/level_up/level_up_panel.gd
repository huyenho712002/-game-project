extends CanvasLayer
## Bảng chọn nâng cấp khi lên cấp. Nghe EventBus.level_up, phát EventBus.upgrade_chosen.
## Việc tạm dừng game do Game quản lý — panel này chạy cả khi pause (process_mode = ALWAYS).

## Khoá nút một chút để người chơi đang bấm tấn công không chọn nhầm.
const INPUT_LOCK_TIME := 0.4

@onready var _title: Label = %Title
@onready var _choices: VBoxContainer = %Choices


func _ready() -> void:
	visible = false
	EventBus.level_up.connect(_on_level_up)


func _on_level_up(new_level: int, choices: Array) -> void:
	_title.text = "LÊN CẤP %d — chọn 1 nâng cấp" % new_level
	for child in _choices.get_children():
		child.queue_free()
	var buttons: Array[Button] = []
	for upgrade: UpgradeData in choices:
		var button := Button.new()
		button.text = "%s\n%s" % [upgrade.display_name, upgrade.description]
		button.custom_minimum_size = Vector2(240, 30)
		button.disabled = true
		button.pressed.connect(_choose.bind(upgrade))
		_choices.add_child(button)
		buttons.append(button)
	visible = true
	await get_tree().create_timer(INPUT_LOCK_TIME, true).timeout
	for button in buttons:
		if is_instance_valid(button):
			button.disabled = false
	if not buttons.is_empty() and is_instance_valid(buttons[0]):
		buttons[0].grab_focus()


func _choose(upgrade: UpgradeData) -> void:
	EventBus.ui_sound_requested.emit()
	visible = false
	EventBus.upgrade_chosen.emit(upgrade)
