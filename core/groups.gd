class_name Groups
extends RefCounted
## Tên các node group dùng chung. Không viết chuỗi group trực tiếp.

## Người chơi còn sống (bị xoá khỏi group khi chết).
const PLAYER := &"player"
## Quái còn sống (bị xoá khỏi group khi chết).
const ENEMY := &"enemy"
## Node chứa hiệu ứng/đạn trong đấu trường (Arena/Effects).
const EFFECT_LAYER := &"effect_layer"
## Vật phẩm đang nằm trên sàn (ngọc EXP, bình máu, rương).
const PICKUP := &"pickup"
## NPC nói chuyện được.
const NPC := &"npc"
