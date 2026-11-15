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
## Tỉ lệ / hệ số chí mạng của người gây đòn (DamageCalculator tung xúc xắc khi trúng).
var crit_chance := 0.0
var crit_damage := 1.5
## true nếu đòn này đã ra chí mạng (DamageCalculator đặt).
var is_critical := false
