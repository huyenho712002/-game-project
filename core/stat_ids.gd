class_name StatIds
extends RefCounted
## Tên các chỉ số nhân vật. Dùng StatIds.MAX_HP ... không viết chuỗi trực tiếp.
##
## Thêm chỉ số mới phải sửa ĐỦ 4 chỗ:
##   1. const ở đây
##   2. CharacterStats (giá trị gốc + to_dictionary)
##   3. @export_enum trong StatModifier
##   4. docs/Hệ thống/Character System.md

const MAX_HP := &"max_hp"
const MOVE_SPEED := &"move_speed"
const ATTACK_POWER := &"attack_power"
const ARMOR := &"armor"
## Hệ số tốc đánh: 1.0 = bình thường, 1.5 = hồi chiêu đòn đánh nhanh hơn 50%.
const ATTACK_SPEED := &"attack_speed"
## Bán kính hút vật phẩm rơi (ngọc EXP, máu...) — px.
const PICKUP_RADIUS := &"pickup_radius"
## Giảm hồi chiêu kỹ năng: 0.25 = hồi chiêu chia cho 1.25.
const SKILL_HASTE := &"skill_haste"
## Tỉ lệ chí mạng: 0.1 = 10% mỗi đòn trúng gây chí mạng.
const CRIT_CHANCE := &"crit_chance"
## Hệ số sát thương chí mạng: 1.5 = đòn chí mạng gây 150% sát thương.
const CRIT_DAMAGE := &"crit_damage"
## Cỡ kỹ năng: 0.4 = mọi đòn/kỹ năng to hơn 40% (hình + vùng trúng).
const SKILL_SIZE := &"skill_size"
