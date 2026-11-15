class_name NpcData
extends Resource
## Dữ liệu một NPC: lời thoại + dịch vụ (hồi máu / ban phước). File: data/npcs/*.tres

@export var id: StringName
@export var display_name := ""
@export var sprite_frames: SpriteFrames
@export var sprite_offset := Vector2(0, -22)
## Lời thoại khi còn dịch vụ (mỗi phần tử = 1 trang).
@export var lines: PackedStringArray = []
## Câu hỏi ở trang cuối (để trống = không có lựa chọn).
@export var offer_text := ""
## Lời thoại khi đã dùng hết dịch vụ.
@export var done_lines: PackedStringArray = []

@export_group("Dịch vụ")
@export_enum("none", "heal", "blessing") var service: String = "none"
## Hồi bao nhiêu phần máu tối đa (heal).
@export_range(0.0, 1.0) var heal_ratio := 0.5
## Nâng cấp ban cho người chơi (blessing).
@export var blessing: UpgradeData
## Số lần dùng dịch vụ mỗi trận.
@export var uses := 1
