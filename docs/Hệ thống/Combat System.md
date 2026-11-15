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
| `reaction_data.gd` | `ReactionData` — 1 phản ứng nguyên tố |
| `reaction_table.gd` | `ReactionTable` — danh sách phản ứng (`data/combat/reactions.tres`) |
| `core/elements.gd` | `Elements` — tên nguyên tố + màu |

## Cách hoạt động
1. Hitbox mỗi frame quét hurtbox của phe đối địch (layer tự đặt theo `target_team`).
2. Gửi `DamageInfo` → `Hurtbox.receive_hit()`.
3. Hurtbox: tìm phản ứng nguyên tố → tung xúc xắc chí mạng (`DamageCalculator.roll_critical`) → trừ giáp → `Health.take_damage` → `Status.apply` → bất tử `invincibility_time` → phát `damage_taken`.

## API công khai
- Hitbox: `target_team`, `one_hit_per_target`, `detect_world`, `active`, `damage`, `knockback`, `statuses`, `source`, `set_target_team()`, `reset_hits()`; signal `hit_landed(hurtbox)`
- Hurtbox: `team`, `invincibility_time`, `receive_hit(info) -> bool`, `set_enabled(bool)`, `grant_invincibility(s)`, `is_invincible()`; signal `hit_received(info, final_amount)`

## Công thức
`final = max(1, round(raw × hệ số phản ứng × hệ số chí mạng − armor))`

**Chí mạng**: người gây đòn có `crit_chance` (0.1 = 10%) và `crit_damage` (1.5 = 150%), đi theo SkillContext → Hitbox/DamageInfo. Mỗi lần trúng tung xúc xắc riêng. Chí mạng → `damage_taken(..., is_critical = true)` → số vàng to có dấu "!". Quái mặc định 0%.

## Nguyên tố & phản ứng
Kỹ năng có `element`: `none`, `fire`, `ice`, `lightning`. Đánh trúng mục tiêu **đang có** hiệu ứng → phản ứng:

| Phản ứng | Đòn | Mục tiêu đang có | Kết quả |
|---|---|---|---|
| Tan chảy | lửa | `slow` | ×2.0, xoá chậm |
| Quá tải | sét | `burn` | ×1.6, xoá bỏng, gây choáng |
| Đóng băng | băng | `shock` | ×1.3, xoá điện, gây `freeze` |
| Vỡ vụn | thường | `freeze` | ×2.5, xoá đóng băng |
| Bùng độc | lửa | `poison` | ×1.6, xoá độc |

Thêm phản ứng = thêm dòng trong `data/combat/reactions.tres` (không sửa code). Phát `reaction_triggered` → chữ bay + âm + rung.

## Việc tiếp theo
- [x] Chí mạng
- [ ] Kháng nguyên tố
- [x] Hit-stop + rung màn hình (phối hợp [[VFX System]])
- [x] Nguyên tố + phản ứng kết hợp
