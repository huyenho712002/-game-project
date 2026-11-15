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
| `level_up/level_up_panel.gd/.tscn` | Bảng chọn nâng cấp (chạy cả khi pause) |
| `end_screen/end_screen.gd/.tscn` | Thắng / thua, nhấn R chơi lại |
| `theme/game_theme.tres` | Font size, màu thanh, nút, khung |

## Tín hiệu EventBus
- HUD nghe: `player_health_changed`, `exp_changed`, `wave_started`, `player_skills_changed`, `skill_cooldown_changed`, `dash_cooldown_changed`
- LevelUpPanel nghe `level_up`, phát `upgrade_chosen`
- EndScreen nghe `game_ended`, phát `restart_requested`

## Việc tiếp theo
- [ ] Font pixel tiếng Việt
- [x] Icon kỹ năng + vòng hồi chiêu
- [ ] Thanh máu boss, icon hiệu ứng
- [ ] Menu chính, tạm dừng
