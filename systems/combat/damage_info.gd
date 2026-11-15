class_name DamageInfo
extends RefCounted
## Gói thông tin một đòn đánh, do HitboxComponent tạo và gửi cho HurtboxComponent.

## Sát thương thô (chưa trừ giáp).
var amount := 0.0
## Node gây đòn (người chơi/quái). Có thể đã bị xoá — kiểm tra is_instance_valid.
var source: Node
## Hướng đẩy lùi (đã chuẩn hoá).
var direction := Vector2.ZERO
## Lực đẩy lùi (px/s).
var knockback := 0.0
## Hiệu ứng gây kèm theo đòn.
var statuses: Array[StatusEffectData] = []
## Nguyên tố (Elements.FIRE ...).
var element: StringName = Elements.NONE
