---
tags: [he-thong]
trang-thai: co-ban
thu-muc: ui/
---
# UI

> [!important] Luật
> UI **chỉ** nghe/phát qua EventBus. Không tham chiếu Player, Enemy hay System.

## File
| File | Nhiệm vụ |
|---|---|
| `hud/hud.gd/.tscn` | Thanh máu, EXP, cấp, đợt |
| `hud/skill_bar.gd` | `SkillBar` — thanh kỹ năng dưới màn hình (tạo ô bằng code) |
| `hud/skill_slot.gd` | `SkillSlot` — 1 ô: biểu tượng, phím tắt, lớp tối hồi chiêu, số giây |
| HUD — `BossBox` | Thanh máu boss + tên pha (ẩn khi không có boss) |
| HUD — `Toast` | Dòng thông báo giữa màn hình (nhặt đồ, boss xuất hiện, đổi pha) |
| `level_up/level_up_panel.gd/.tscn` | Bảng chọn nâng cấp (chạy cả khi pause) |
| `end_screen/end_screen.gd/.tscn` | Thắng / thua, nhấn R chơi lại |
| `theme/game_theme.tres` | Font size, màu thanh, nút, khung |

## Tín hiệu EventBus
- HUD nghe: `player_health_changed`, `exp_changed`, `wave_started`, `player_skills_changed`, `skill_cooldown_changed`, `dash_cooldown_changed`, `boss_spawned`, `boss_health_changed`, `boss_phase_changed`, `boss_defeated`, `player_equipment_changed`, `toast_requested`
- LevelUpPanel nghe `level_up`, phát `upgrade_chosen`
- EndScreen nghe `game_ended`, phát `restart_requested`

## Việc tiếp theo
- [ ] Font pixel tiếng Việt
- [x] Icon kỹ năng + vòng hồi chiêu
- [x] Thanh máu boss
- [ ] Icon hiệu ứng trạng thái
- [ ] Menu chính, tạm dừng
