class_name PropPlacement
extends Resource
## Một vật thể đặt sẵn trong đấu trường (thùng gỗ, thùng nổ, bẫy gai, NPC...).
## Arena tạo [member scene] tại [member position]; nếu có [member data] thì gán vào thuộc tính "data" của node.

@export var scene: PackedScene
@export var position := Vector2.ZERO
## Dữ liệu riêng (vd NpcData). Để trống nếu scene không cần.
@export var data: Resource
