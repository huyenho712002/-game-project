---
tags: [he-thong]
trang-thai: chay
thu-muc: systems/progression/
---
# Progression System
*EXP, Level, nâng cấp giữa trận*

## File
| File | Nhiệm vụ |
|---|---|
| `progression_data.gd` | `ProgressionData` — đường EXP + kho nâng cấp |
| `upgrade_data.gd` | `UpgradeData` — 1 lựa chọn nâng cấp |
| `progression_system.gd` | `ProgressionSystem` — node trong Game |

## Luồng
`exp_collected` (nhặt ngọc EXP — [[Pickup System]]) → cộng EXP → đủ thì lên cấp → phát `level_up(level, 3 lựa chọn)` → Game pause, [[UI]] hiện bảng → người chơi chọn → `upgrade_chosen` → cộng modifier nguồn `upgrades` vào Player → Game bỏ pause.
Lên nhiều cấp một lúc → hiện bảng lần lượt.
Thẻ chỉ được đưa ra khi: chưa chọn đủ `max_stacks` lần (0 = vô hạn) và người chơi **có** `required_skill` (nếu thẻ yêu cầu). Thẻ có `skill_bonus` → `SkillCaster.add_skill_bonus(required_skill, bonus)`.

## Tín hiệu EventBus
Nghe: `player_spawned`, `exp_collected`, `upgrade_chosen` · Phát: `exp_changed`, `level_up`

## Nâng cấp có sẵn
Sức mạnh (+20% tấn công), Da sắt (+2 giáp), Nhanh nhẹn (+12% tốc chạy), Sinh lực (+25 máu), Cuồng nộ (+20% tốc đánh), Nam châm (+40% tầm hút), Thần tốc (−15% hồi chiêu), Mắt ưng (+8% chí mạng), **Kiếm khí tinh luyện** (Samurai — Kiếm khí to/dài hơn 25%, +15% sát thương, tối đa 5 lần)

## Việc tiếp theo
- [x] Ngọc EXP rơi ra phải nhặt
- [x] Nâng cấp kỹ năng (`required_skill` + `skill_bonus` + `max_stacks`)
- [ ] Mở kỹ năng mới khi lên cấp
- [ ] Độ hiếm nâng cấp
