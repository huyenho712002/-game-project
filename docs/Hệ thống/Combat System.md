---
tags: [he-thong]
trang-thai: chay
thu-muc: systems/combat/
---
# Combat System
*Sát thương, hitbox, va chạm*

## File
| File | Nhiệm vụ |
|---|---|
| `hitbox_component.gd` | `HitboxComponent` (Area2D) — vùng **gây** đòn |
| `hurtbox_component.gd` | `HurtboxComponent` (Area2D) — vùng **nhận** đòn |
| `damage_info.gd` | `DamageInfo` — gói thông tin đòn đánh |
| `damage_calculator.gd` | `DamageCalculator` — **nơi duy nhất** tính sát thương cuối |

## Cách hoạt động
1. Hitbox mỗi frame quét hurtbox của phe đối địch (layer tự đặt theo `target_team`).
2. Gửi `DamageInfo` → `Hurtbox.receive_hit()`.
3. Hurtbox: trừ giáp → `Health.take_damage` → `Status.apply` → bất tử `invincibility_time` → phát `damage_taken`.

## API công khai
- Hitbox: `target_team`, `one_hit_per_target`, `detect_world`, `active`, `damage`, `knockback`, `statuses`, `source`, `set_target_team()`, `reset_hits()`; signal `hit_landed(hurtbox)`
- Hurtbox: `team`, `invincibility_time`, `receive_hit(info) -> bool`, `set_enabled(bool)`; signal `hit_received(info, final_amount)`

## Công thức
`final = max(1, round(raw − armor))`

## Việc tiếp theo
- [ ] Chí mạng
- [ ] Kháng nguyên tố
- [ ] Hit-stop + rung màn hình (phối hợp [[VFX System]])
