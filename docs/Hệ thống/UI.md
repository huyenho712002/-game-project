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
| `end_screen/end_screen.gd/.tscn` | Thắng / thua + thống kê trận, kỷ lục, đấu trường mở khoá; nút Chơi lại / Về menu |
| `main_menu/main_menu.gd/.tscn` | Menu chính: Chơi (chọn lớp + đấu trường, khoá/mở, kỷ lục) / Cài đặt / Thoát |
| `pause_menu/pause_menu.gd/.tscn` | Esc: Tiếp tục / Cài đặt / Chơi lại / Về menu |
| `settings/settings_panel.gd` | `SettingsPanel` — âm lượng 3 kênh, toàn màn hình, rung màn hình |
| `dialogue/dialogue_box.gd/.tscn` | Hộp thoại NPC, lựa chọn Đồng ý / Thôi |
| `theme/game_theme.tres` | Font size, màu thanh, nút, khung |

## Tín hiệu EventBus
- HUD nghe: `player_health_changed`, `exp_changed`, `wave_started`, `player_skills_changed`, `skill_cooldown_changed`, `dash_cooldown_changed`, `boss_spawned`, `boss_health_changed`, `boss_phase_changed`, `boss_defeated`, `player_equipment_changed`, `toast_requested`
- LevelUpPanel nghe `level_up`, phát `upgrade_chosen`
- EndScreen nghe `run_finished`, `game_ended`; phát `restart_requested`, `main_menu_requested`
- MainMenu phát `play_requested`, `quit_requested`; đọc `GameCatalog` + `SaveGame`
- PauseMenu phát `pause_toggle_requested`, `restart_requested`, `main_menu_requested`; nghe `pause_menu_changed`
- DialogueBox nghe `dialogue_requested`, phát `dialogue_closed`
- Nút bấm phát `ui_sound_requested`

## Việc tiếp theo
- [ ] Font pixel tiếng Việt
- [x] Icon kỹ năng + vòng hồi chiêu
- [x] Thanh máu boss
- [ ] Icon hiệu ứng trạng thái
- [x] Menu chính, tạm dừng, cài đặt, hộp thoại
