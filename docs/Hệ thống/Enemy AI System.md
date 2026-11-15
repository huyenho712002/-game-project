---
tags: [he-thong]
trang-thai: co-ban
thu-muc: systems/enemy_ai/
---
# Enemy AI System
*Creep, Boss, hành vi*

## File
| File | Nhiệm vụ |
|---|---|
| `enemy_data.gd` | `EnemyData` — dữ liệu loại quái |
| `enemy.gd/.tscn` | `Enemy` — quái dùng chung, cấu hình hoàn toàn từ EnemyData |
| `enemy_brain.gd` | `EnemyBrain` — lớp gốc "bộ não" |
| `brains/chase_brain.gd/.tscn` | `ChaseBrain` — đuổi thẳng người chơi |

## Nguyên tắc
- **Brain chỉ trả về vận tốc mong muốn** (`get_desired_velocity`). Không tự di chuyển, không gây sát thương.
- `Enemy` cộng vận tốc brain + đẩy lùi, xử lý chết, phát `enemy_died`.
- Sát thương chạm = `ContactHitbox` (HitboxComponent) dùng `contact_damage`, `contact_statuses`.

## Thêm hành vi mới
Tạo `brains/<tên>_brain.gd` kế thừa `EnemyBrain` + `.tscn` → gán vào `EnemyData.brain_scene`.

## Quái hiện có
| id | Cấp | Ghi chú |
|---|---|---|
| `slime` | small | |
| `venom_slime` | small | gây độc khi chạm |
| `skeleton` | normal | giáp 1 |
| `bone_knight` | elite | máu 260, giáp 3, đẩy lùi mạnh |

## Việc tiếp theo
- [ ] Brain đánh xa, brain lao tới
- [ ] Boss nhiều pha + thanh máu boss
- [ ] Quái dùng `SkillCasterComponent`
