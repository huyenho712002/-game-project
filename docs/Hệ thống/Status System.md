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
`apply(data)`, `has_status(id)`, `is_stunned()`, `get_tint()`, `clear_all()`; signals `status_added`, `status_removed`

## Dữ liệu có sẵn
`slow` (−45% tốc chạy), `poison` (2 sát thương / 0.5s, 3s), `stun` (0.6s — chưa có kỹ năng nào dùng)

## Ghi chú
Đẩy lùi KHÔNG phải status — là `knockback` trong DamageInfo ([[Combat System]]).

## Việc tiếp theo
- [ ] Cộng dồn tầng (stack), đóng băng, bỏng, nguyền
- [ ] Icon hiệu ứng trên HUD
