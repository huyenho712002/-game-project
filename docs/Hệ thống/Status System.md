---
tags: [he-thong]
trang-thai: chay
thu-muc: systems/status/
---
# Status System
*Choáng, độc, đẩy lùi, đóng băng, buff/debuff*

## File
| File | Nhiệm vụ |
|---|---|
| `status_effect_data.gd` | `StatusEffectData` — dữ liệu hiệu ứng |
| `status_component.gd` | `StatusComponent` — hiệu ứng đang có trên 1 thực thể |

## Hỗ trợ
- Thời gian (`duration`); áp lại → **làm mới** thời gian, không cộng dồn.
- Sát thương theo thời gian (`tick_interval`, `damage_per_tick`).
- Khống chế (`stuns`) — Player/Enemy kiểm tra `is_stunned()`.
- Đổi chỉ số (`modifiers`) → StatsComponent nguồn `status:<id>`.
- Màu (`tint`) — [[VFX System]] nhuộm sprite.

## API công khai
`apply(data)`, `remove(id)`, `has_status(id)`, `is_stunned()`, `get_tint()`, `clear_all()`; signals `status_added`, `status_removed`

## Dữ liệu có sẵn
`slow` (−45% tốc chạy), `poison` (2 sát thương / 0.5s, 3s), `stun` (0.6s — Đập đất, phản ứng Quá tải), `burn` (3 sát thương / 0.5s, 3s), `shock` (−2 giáp, 2.5s), `freeze` (khống chế 1.4s — phản ứng Đóng băng)

## Ghi chú
Đẩy lùi KHÔNG phải status — là `knockback` trong DamageInfo ([[Combat System]]).

## Việc tiếp theo
- [x] Đóng băng, bỏng, nhiễm điện
- [ ] Cộng dồn tầng (stack), nguyền
- [ ] Icon hiệu ứng trên HUD
