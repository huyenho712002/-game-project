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

## Luật đợt
- Đợt kết thúc khi đã sinh hết **và** giết hết quái (đếm group `enemy`).
- Nghỉ `time_between_waves` rồi sang đợt kế. Hết đợt → `arena_cleared`.
- Quái sinh ngẫu nhiên, cách người chơi ≥ `min_spawn_distance`.

## API công khai
`setup(data)`, `start(first_wave = 0)`, `add_entity(node, pos)`, `get_bounds()`, `get_player_spawn_position()`

## Đấu trường có sẵn
`arena_01` — "Hầm mộ bị lãng quên", 960×640, 4 đợt (thêm cung thủ, quỷ đói).
`arena_03` — "Ngai Tro tàn", 800×640, 3 đợt, đợt cuối boss **Chúa tể Tro tàn**.

## Việc tiếp theo
- [ ] Vật cản, cột đá, đuốc (ánh sáng)
- [ ] Vật thể tương tác
- [ ] Báo trước vị trí sinh quái
