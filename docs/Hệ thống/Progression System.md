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

## Tín hiệu EventBus
Nghe: `player_spawned`, `exp_collected`, `upgrade_chosen` · Phát: `exp_changed`, `level_up`

## Nâng cấp có sẵn
Sức mạnh (+20% tấn công), Da sắt (+2 giáp), Nhanh nhẹn (+12% tốc chạy), Sinh lực (+25 máu), Cuồng nộ (+20% tốc đánh), Nam châm (+40% tầm hút), Thần tốc (−15% hồi chiêu)

## Việc tiếp theo
- [x] Ngọc EXP rơi ra phải nhặt
- [ ] Nâng cấp kỹ năng / mở kỹ năng mới
- [ ] Độ hiếm nâng cấp
