class_name ReactionData
extends Resource
## Phản ứng nguyên tố: đòn có nguyên tố [trigger_element] đánh trúng mục tiêu đang có hiệu ứng [required_status]
## -> nhân sát thương, có thể xoá hiệu ứng cũ và gắn hiệu ứng mới. File: data/combat/reactions.tres

@export var id: StringName
@export var display_name := ""
@export_enum("none", "fire", "ice", "lightning") var trigger_element: String = "fire"
## id của StatusEffectData mục tiêu phải đang có.
@export var required_status: StringName
@export var damage_multiplier := 1.5
## Xoá hiệu ứng [required_status] sau khi phản ứng.
@export var consume_status := true
## Hiệu ứng gắn thêm khi phản ứng (để trống = không).
@export var applied_status: StatusEffectData
## Màu chữ bay lên.
@export var color := Color(1.0, 0.8, 0.3)
