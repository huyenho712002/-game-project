class_name UpgradeData
extends Resource
## Một lựa chọn nâng cấp khi lên cấp giữa trận. File mẫu: data/upgrades/*.tres
## Chọn nhiều lần thì cộng dồn.

@export var id: StringName
@export var display_name := ""
@export_multiline var description := ""
@export var icon: Texture2D
@export var modifiers: Array[StatModifier] = []

@export_group("Nâng cấp kỹ năng")
## Chỉ hiện thẻ khi người chơi CÓ kỹ năng này (để trống = luôn hiện).
@export var required_skill: SkillData
## Tăng sức mạnh cho required_skill (to hơn, xa hơn, mạnh hơn).
@export var skill_bonus: SkillBonus
## Số lần chọn tối đa trong 1 trận (0 = không giới hạn).
@export var max_stacks := 0
