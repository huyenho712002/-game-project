---
tags: [he-thong]
trang-thai: chay
thu-muc: systems/arena/
---
# Arena System
*Map, wave, sinh quái*

## File
| File | Nhiệm vụ |
|---|---|
| `arena_data.gd` | `ArenaData` — kích thước, sàn, màu môi trường, đợt quái |
| `wave_data.gd` | `WaveData` — 1 đợt |
| `wave_entry.gd` | `WaveEntry` — 1 nhóm quái trong đợt |
| `arena.gd/.tscn` | `Arena` — sàn, tường tự dựng, `CanvasModulate`, lớp `Entities` (y-sort), lớp `Effects` |
| `wave_spawner.gd` | `WaveSpawner` — hàng chờ sinh quái, kết thúc đợt |
| `prop_placement.gd` | `PropPlacement` — 1 vật đặt sẵn (scene + vị trí + data) |

## Luật đợt
- Đợt kết thúc khi đã sinh hết **và** giết hết quái (đếm group `enemy`).
- Nghỉ `time_between_waves` rồi sang đợt kế. Hết đợt → `arena_cleared`.
- Quái sinh ngẫu nhiên, cách người chơi ≥ `min_spawn_distance`.

## API công khai
`setup(data)`, `start(first_wave = 0)`, `add_entity(node, pos)`, `get_bounds()`, `get_player_spawn_position()`

## Đấu trường có sẵn
| id | Tên | Mở khoá | Đợt | Vật thể |
|---|---|---|---|---|
| `arena_01` | Hầm mộ bị lãng quên | sẵn | 4 | Bà Đồng, thùng gỗ, thùng nổ |
| `arena_02` | Đầm lầy độc | thắng arena_01 | 4 | Ẩn sĩ, bẫy gai, thùng |
| `arena_03` | Ngai Tro tàn | thắng arena_02 | 3 (boss) | thùng nổ, thùng gỗ |

Mở khoá: `ArenaData.required_arena` + `SaveGame`. Thứ tự hiện ở menu: `data/catalog.tres`.

## Việc tiếp theo
- [ ] Vật cản, cột đá, đuốc (ánh sáng)
- [x] Vật thể tương tác ([[Props System]])
- [ ] Báo trước vị trí sinh quái
