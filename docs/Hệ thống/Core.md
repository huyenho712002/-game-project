---
tags: [he-thong]
trang-thai: chay
thu-muc: core/
---
# Core

**Mục đích:** khung xương dùng chung — kênh tín hiệu, phím, hằng số, scene gốc.

## File
| File | Nhiệm vụ |
|---|---|
| `core/event_bus.gd` | Autoload `EventBus` — chỉ khai báo signal ([[02 Kiến trúc tổng thể#EventBus]]) |
| `core/game_input.gd` | Autoload `GameInput` — đăng ký phím, hằng `GameInput.ATTACK`..., `SKILL_ACTIONS` theo slot, `is_mouse_aiming()`, `key_label(action)` |
| `core/audio_buses.gd` | `AudioBuses` — tên kênh âm thanh, `ensure()`, `set_volume()` |
| `core/elements.gd` | `Elements` — tên nguyên tố (`FIRE`, `ICE`, `LIGHTNING`, `NONE`) + `color()` |
| `core/stat_ids.gd` | `StatIds` — tên chỉ số |
| `core/physics_layers.gd` | `PhysicsLayers` — layer va chạm, enum `Team` |
| `core/groups.gd` | `Groups` — tên group |
| `core/direction8.gd` | `Direction8` — đổi vector → 8 hướng |
| `core/app/app.gd/.tscn` | **Main scene** `App` — chuyển Menu chính ↔ Trận đấu, giữ AudioSystem, xử lý chơi lại / về menu / thoát, tham số chạy thử |
| `core/app/game_catalog.gd` | `GameCatalog` — danh sách lớp + đấu trường ở menu (`data/catalog.tres`) |
| `core/game/game.gd/.tscn` | `Game` — 1 trận: ráp hệ thống, tạo Player, tạm dừng theo lý do, thắng/thua, ghi kết quả |
| `core/save/save_game.gd` | `SaveGame` — lưu tiến trình ngoài trận (`user://save.cfg`): đấu trường đã thắng, kỷ lục, tổng trận |
| `core/save/game_settings.gd` | `GameSettings` — âm lượng, toàn màn hình, rung màn hình |

## Luật
- `Game` là nơi **duy nhất** đổi `get_tree().paused`. Tạm dừng theo **lý do**: `level_up`, `menu`, `dialogue`, `over` — còn lý do nào là còn dừng. Game bị gỡ (về menu/chơi lại) → tự bỏ dừng.
- UI được đọc **tiện ích static** trong core: `GameInput`, `GameSettings`, `SaveGame` (không phải hệ thống gameplay).
- `Game` không chứa luật chơi.
- Thêm phím → chỉ sửa `game_input.gd` + bảng phím trong [[08 Hướng dẫn chạy thử]].
- Thêm chỉ số → làm đủ 4 bước ghi ở đầu `stat_ids.gd`.
