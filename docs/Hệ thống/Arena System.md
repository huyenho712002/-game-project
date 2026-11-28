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
| `map_backdrop.gd` | `MapBackdrop` — gốc scene hình nền vẽ sẵn nhiều lớp; lớp xa trôi theo camera (`drift` theo tên node) |

## Luật đợt
- Đợt kết thúc khi đã sinh hết **và** giết hết quái (đếm group `enemy`).
- Nghỉ `time_between_waves` rồi sang đợt kế. Hết đợt → `arena_cleared`.
- Quái sinh ngẫu nhiên, cách người chơi ≥ `min_spawn_distance`.

## API công khai
`setup(data)`, `start(first_wave = 0)`, `add_entity(node, pos)`, `get_bounds()` (vùng đi được), `get_camera_bounds()` (cả bức tranh), `get_player_spawn_position()`

## Màn cuộn ngang (beat'em up 2.5D)
`ArenaData.scroll_stage = true`, `size.x` = chiều dài màn, `encounter_x[i]` = điểm kích hoạt đợt i.
Người chơi đi sang phải, camera đi theo và không lùi lại. Tới `encounter_x[i]` → `Arena.lock_screen()` khoá khung hình, quái tràn vào từ 2 mép (`get_view_rect`); hết quái → `unlock_screen()` + `EventBus.stage_gate_changed(true)` (HUD hiện "TIẾN LÊN ➜"). Đợt cuối = boss → thắng. Nền dài: các lớp dùng `region` rộng + shader `ambient.gdshader` lặp ảnh soi gương (bỏ lề `tile_margin`), `MapBackdrop.tiles` nhân đèn cho từng ô; tiền cảnh chỉ ở đầu + cuối màn; cây thông đặt ở chỗ nối ô.

## Bản đồ có hình nền vẽ sẵn
`ArenaData.backdrop_scene` (vd. `assets/maps/norse_ruins/norse_ruins.tscn`) → bỏ sàn lặp + viền; `size` = cỡ bức tranh; `walk_area` = vùng đi được (tường bao quanh vùng này, quái sinh trong đó). Lớp tiền cảnh `z_index` 50 (che nhân vật), lớp nền `z_index` -100.
2.5D / ánh sáng (ArenaData): `depth_scale_far` (nhỏ dần về phía xa, 1 = tắt — giữ 1 để pixel sắc), `player_light` (độ sáng đèn quanh người chơi), `scenery_tint` (nhuộm nền + vật trang trí; nhân vật không bị nhuộm → dùng kèm `ambient_color` sáng).
Thêm bản đồ mới: tạo scene hình nền giống norse_ruins.tscn + 1 file `data/arenas/<id>.tres` + thêm vào `data/catalog.tres`.

## Đấu trường có sẵn
| id | Tên | Mở khoá | Đợt | Vật thể |
|---|---|---|---|---|
| `norse_ruins` | Tàn tích Bắc Âu (hình nền vẽ sẵn) | sẵn | 3 (boss Jötunn Băng) | — |
| `arena_01` | Hầm mộ bị lãng quên | thắng norse_ruins + có Đá Rune Băng | 4 | Bà Đồng, thùng gỗ, thùng nổ |
| `arena_02` | Đầm lầy độc | thắng arena_01 | 4 | Ẩn sĩ, bẫy gai, thùng |
| `arena_03` | Ngai Tro tàn | thắng arena_02 | 3 (boss) | thùng nổ, thùng gỗ |

Mở khoá: `ArenaData.required_arena` + `required_item` (id trang bị phải có trong Kho đồ) — kiểm bằng `GameCatalog.is_arena_open`. Thứ tự hiện ở menu: `data/catalog.tres`.

## Việc tiếp theo
- [ ] Vật cản, cột đá, đuốc (ánh sáng)
- [x] Vật thể tương tác ([[Props System]])
- [ ] Báo trước vị trí sinh quái
