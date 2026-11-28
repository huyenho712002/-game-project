---
tags: [thong-so, tu-dong]
---
# Thông số - Đấu trường

> [!info] Cách chỉnh
> Sửa số ở cột **Giá trị** → lưu → bảo AI **"áp dụng thông số"**. Không sửa cột **Mã**.
> Số thập phân dùng dấu chấm hoặc phẩy đều được (`0.5` = `0,5`). Dòng không có Mã chỉ để xem.
> Note này do công cụ tự sinh từ `data/*.tres` — xem [[00 Cách chỉnh thông số]].

Mỗi đợt có thể gồm nhiều nhóm quái; quái sinh lần lượt theo Giãn cách sinh.

## Tàn tích Bắc Âu · `norse_ruins`

%% res://data/arenas/norse_ruins.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Tàn tích Bắc Âu |  | `display_name` |
| Mô tả | Đi qua phế tích phủ tuyết dưới cực quang: dẹp từng toán Draugr chặn đường, cuối đường là Jötunn Băng giữ Đá Rune Băng. |  | `description` |
| Nghỉ giữa các đợt | 3 | giây | `time_between_waves` |
| Chờ nhặt đồ trước khi thắng | 3 | giây | `victory_delay` |
| Quái sinh cách người tối thiểu | 300 | px | `min_spawn_distance` |

### Đợt quái — Tàn tích Bắc Âu

%% res://data/arenas/norse_ruins.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Đợt 1 · Draugr · Số lượng | 4 |  | `waves/0/entries/0/count` |
| Đợt 1 · Draugr · Giãn cách sinh | 1.2 | giây | `waves/0/entries/0/spawn_interval` |
| Đợt 1 · Draugr · Chờ trước khi sinh | 0 | giây | `waves/0/entries/0/start_delay` |
| Đợt 2 · Draugr · Số lượng | 7 |  | `waves/1/entries/0/count` |
| Đợt 2 · Draugr · Giãn cách sinh | 1 | giây | `waves/1/entries/0/spawn_interval` |
| Đợt 2 · Draugr · Chờ trước khi sinh | 0 | giây | `waves/1/entries/0/start_delay` |
| Đợt 3 · Draugr · Số lượng | 5 |  | `waves/2/entries/0/count` |
| Đợt 3 · Draugr · Giãn cách sinh | 1 | giây | `waves/2/entries/0/spawn_interval` |
| Đợt 3 · Draugr · Chờ trước khi sinh | 0 | giây | `waves/2/entries/0/start_delay` |
| Đợt 3 · Thủ lĩnh Draugr · Số lượng | 1 |  | `waves/2/entries/1/count` |
| Đợt 3 · Thủ lĩnh Draugr · Giãn cách sinh | 0.8 | giây | `waves/2/entries/1/spawn_interval` |
| Đợt 3 · Thủ lĩnh Draugr · Chờ trước khi sinh | 4 | giây | `waves/2/entries/1/start_delay` |
| Đợt 4 · Jötunn Băng · Số lượng | 1 |  | `waves/3/entries/0/count` |
| Đợt 4 · Jötunn Băng · Giãn cách sinh | 0.8 | giây | `waves/3/entries/0/spawn_interval` |
| Đợt 4 · Jötunn Băng · Chờ trước khi sinh | 0 | giây | `waves/3/entries/0/start_delay` |

## Hầm mộ bị lãng quên · `arena_01`

%% res://data/arenas/arena_01.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Hầm mộ bị lãng quên |  | `display_name` |
| Mô tả | Hầm mộ cổ đầy xác sống. Bà Đồng ở góc trái có thể chữa thương. |  | `description` |
| Nghỉ giữa các đợt | 3 | giây | `time_between_waves` |
| Chờ nhặt đồ trước khi thắng | 2.5 | giây | `victory_delay` |
| Quái sinh cách người tối thiểu | 200 | px | `min_spawn_distance` |
| Mở khoá khi | thắng Tàn tích Bắc Âu + có Đá Rune Băng | *(chỉ xem)* |  |

### Đợt quái — Hầm mộ bị lãng quên

%% res://data/arenas/arena_01.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Đợt 1 · Slime · Số lượng | 6 |  | `waves/0/entries/0/count` |
| Đợt 1 · Slime · Giãn cách sinh | 0.7 | giây | `waves/0/entries/0/spawn_interval` |
| Đợt 1 · Slime · Chờ trước khi sinh | 0 | giây | `waves/0/entries/0/start_delay` |
| Đợt 2 · Slime · Số lượng | 8 |  | `waves/1/entries/0/count` |
| Đợt 2 · Slime · Giãn cách sinh | 0.6 | giây | `waves/1/entries/0/spawn_interval` |
| Đợt 2 · Slime · Chờ trước khi sinh | 0 | giây | `waves/1/entries/0/start_delay` |
| Đợt 2 · Bộ xương · Số lượng | 3 |  | `waves/1/entries/1/count` |
| Đợt 2 · Bộ xương · Giãn cách sinh | 1.2 | giây | `waves/1/entries/1/spawn_interval` |
| Đợt 2 · Bộ xương · Chờ trước khi sinh | 2 | giây | `waves/1/entries/1/start_delay` |
| Đợt 3 · Bộ xương · Số lượng | 6 |  | `waves/2/entries/0/count` |
| Đợt 3 · Bộ xương · Giãn cách sinh | 0.9 | giây | `waves/2/entries/0/spawn_interval` |
| Đợt 3 · Bộ xương · Chờ trước khi sinh | 0 | giây | `waves/2/entries/0/start_delay` |
| Đợt 3 · Slime độc · Số lượng | 6 |  | `waves/2/entries/1/count` |
| Đợt 3 · Slime độc · Giãn cách sinh | 0.8 | giây | `waves/2/entries/1/spawn_interval` |
| Đợt 3 · Slime độc · Chờ trước khi sinh | 1.5 | giây | `waves/2/entries/1/start_delay` |
| Đợt 3 · Cung thủ xương · Số lượng | 3 |  | `waves/2/entries/2/count` |
| Đợt 3 · Cung thủ xương · Giãn cách sinh | 1.5 | giây | `waves/2/entries/2/spawn_interval` |
| Đợt 3 · Cung thủ xương · Chờ trước khi sinh | 3 | giây | `waves/2/entries/2/start_delay` |
| Đợt 4 · Slime · Số lượng | 10 |  | `waves/3/entries/0/count` |
| Đợt 4 · Slime · Giãn cách sinh | 0.5 | giây | `waves/3/entries/0/spawn_interval` |
| Đợt 4 · Slime · Chờ trước khi sinh | 0 | giây | `waves/3/entries/0/start_delay` |
| Đợt 4 · Slime độc · Số lượng | 4 |  | `waves/3/entries/1/count` |
| Đợt 4 · Slime độc · Giãn cách sinh | 1 | giây | `waves/3/entries/1/spawn_interval` |
| Đợt 4 · Slime độc · Chờ trước khi sinh | 2 | giây | `waves/3/entries/1/start_delay` |
| Đợt 4 · Bộ xương · Số lượng | 5 |  | `waves/3/entries/2/count` |
| Đợt 4 · Bộ xương · Giãn cách sinh | 1 | giây | `waves/3/entries/2/spawn_interval` |
| Đợt 4 · Bộ xương · Chờ trước khi sinh | 3 | giây | `waves/3/entries/2/start_delay` |
| Đợt 4 · Kỵ sĩ xương · Số lượng | 1 |  | `waves/3/entries/3/count` |
| Đợt 4 · Kỵ sĩ xương · Giãn cách sinh | 1 | giây | `waves/3/entries/3/spawn_interval` |
| Đợt 4 · Kỵ sĩ xương · Chờ trước khi sinh | 6 | giây | `waves/3/entries/3/start_delay` |
| Đợt 4 · Quỷ đói · Số lượng | 2 |  | `waves/3/entries/4/count` |
| Đợt 4 · Quỷ đói · Giãn cách sinh | 2 | giây | `waves/3/entries/4/spawn_interval` |
| Đợt 4 · Quỷ đói · Chờ trước khi sinh | 4 | giây | `waves/3/entries/4/start_delay` |

## Đầm lầy độc · `arena_02`

%% res://data/arenas/arena_02.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Đầm lầy độc |  | `display_name` |
| Mô tả | Đầm lầy sương độc, bẫy gai và quỷ đói. Ẩn sĩ ban phước sức mạnh. |  | `description` |
| Nghỉ giữa các đợt | 3.5 | giây | `time_between_waves` |
| Chờ nhặt đồ trước khi thắng | 2.5 | giây | `victory_delay` |
| Quái sinh cách người tối thiểu | 220 | px | `min_spawn_distance` |
| Mở khoá khi | thắng Hầm mộ bị lãng quên | *(chỉ xem)* |  |

### Đợt quái — Đầm lầy độc

%% res://data/arenas/arena_02.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Đợt 1 · Slime độc · Số lượng | 10 |  | `waves/0/entries/0/count` |
| Đợt 1 · Slime độc · Giãn cách sinh | 0.6 | giây | `waves/0/entries/0/spawn_interval` |
| Đợt 1 · Slime độc · Chờ trước khi sinh | 0 | giây | `waves/0/entries/0/start_delay` |
| Đợt 2 · Quỷ đói · Số lượng | 5 |  | `waves/1/entries/0/count` |
| Đợt 2 · Quỷ đói · Giãn cách sinh | 1.4 | giây | `waves/1/entries/0/spawn_interval` |
| Đợt 2 · Quỷ đói · Chờ trước khi sinh | 0 | giây | `waves/1/entries/0/start_delay` |
| Đợt 2 · Cung thủ xương · Số lượng | 4 |  | `waves/1/entries/1/count` |
| Đợt 2 · Cung thủ xương · Giãn cách sinh | 1.2 | giây | `waves/1/entries/1/spawn_interval` |
| Đợt 2 · Cung thủ xương · Chờ trước khi sinh | 2 | giây | `waves/1/entries/1/start_delay` |
| Đợt 3 · Bộ xương · Số lượng | 8 |  | `waves/2/entries/0/count` |
| Đợt 3 · Bộ xương · Giãn cách sinh | 0.7 | giây | `waves/2/entries/0/spawn_interval` |
| Đợt 3 · Bộ xương · Chờ trước khi sinh | 0 | giây | `waves/2/entries/0/start_delay` |
| Đợt 3 · Slime độc · Số lượng | 8 |  | `waves/2/entries/1/count` |
| Đợt 3 · Slime độc · Giãn cách sinh | 0.6 | giây | `waves/2/entries/1/spawn_interval` |
| Đợt 3 · Slime độc · Chờ trước khi sinh | 1.5 | giây | `waves/2/entries/1/start_delay` |
| Đợt 3 · Cung thủ xương · Số lượng | 4 |  | `waves/2/entries/2/count` |
| Đợt 3 · Cung thủ xương · Giãn cách sinh | 1.5 | giây | `waves/2/entries/2/spawn_interval` |
| Đợt 3 · Cung thủ xương · Chờ trước khi sinh | 3 | giây | `waves/2/entries/2/start_delay` |
| Đợt 4 · Kỵ sĩ xương · Số lượng | 2 |  | `waves/3/entries/0/count` |
| Đợt 4 · Kỵ sĩ xương · Giãn cách sinh | 4 | giây | `waves/3/entries/0/spawn_interval` |
| Đợt 4 · Kỵ sĩ xương · Chờ trước khi sinh | 0 | giây | `waves/3/entries/0/start_delay` |
| Đợt 4 · Quỷ đói · Số lượng | 6 |  | `waves/3/entries/1/count` |
| Đợt 4 · Quỷ đói · Giãn cách sinh | 1 | giây | `waves/3/entries/1/spawn_interval` |
| Đợt 4 · Quỷ đói · Chờ trước khi sinh | 2 | giây | `waves/3/entries/1/start_delay` |

## Ngai Tro tàn · `arena_03`

%% res://data/arenas/arena_03.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Ngai Tro tàn |  | `display_name` |
| Mô tả | Ngai vàng tro tàn — nơi Chúa tể Tro tàn chờ đợi. |  | `description` |
| Nghỉ giữa các đợt | 4 | giây | `time_between_waves` |
| Chờ nhặt đồ trước khi thắng | 2.5 | giây | `victory_delay` |
| Quái sinh cách người tối thiểu | 220 | px | `min_spawn_distance` |
| Mở khoá khi | thắng Đầm lầy độc | *(chỉ xem)* |  |

### Đợt quái — Ngai Tro tàn

%% res://data/arenas/arena_03.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Đợt 1 · Slime lửa · Số lượng | 12 |  | `waves/0/entries/0/count` |
| Đợt 1 · Slime lửa · Giãn cách sinh | 0.5 | giây | `waves/0/entries/0/spawn_interval` |
| Đợt 1 · Slime lửa · Chờ trước khi sinh | 0 | giây | `waves/0/entries/0/start_delay` |
| Đợt 1 · Cung thủ xương · Số lượng | 4 |  | `waves/0/entries/1/count` |
| Đợt 1 · Cung thủ xương · Giãn cách sinh | 1.2 | giây | `waves/0/entries/1/spawn_interval` |
| Đợt 1 · Cung thủ xương · Chờ trước khi sinh | 2 | giây | `waves/0/entries/1/start_delay` |
| Đợt 2 · Quỷ đói · Số lượng | 6 |  | `waves/1/entries/0/count` |
| Đợt 2 · Quỷ đói · Giãn cách sinh | 1.2 | giây | `waves/1/entries/0/spawn_interval` |
| Đợt 2 · Quỷ đói · Chờ trước khi sinh | 0 | giây | `waves/1/entries/0/start_delay` |
| Đợt 2 · Slime lửa · Số lượng | 10 |  | `waves/1/entries/1/count` |
| Đợt 2 · Slime lửa · Giãn cách sinh | 0.5 | giây | `waves/1/entries/1/spawn_interval` |
| Đợt 2 · Slime lửa · Chờ trước khi sinh | 2 | giây | `waves/1/entries/1/start_delay` |
| Đợt 2 · Kỵ sĩ xương · Số lượng | 1 |  | `waves/1/entries/2/count` |
| Đợt 2 · Kỵ sĩ xương · Giãn cách sinh | 0.8 | giây | `waves/1/entries/2/spawn_interval` |
| Đợt 2 · Kỵ sĩ xương · Chờ trước khi sinh | 5 | giây | `waves/1/entries/2/start_delay` |
| Đợt 3 · Chúa tể Tro tàn · Số lượng | 1 |  | `waves/2/entries/0/count` |
| Đợt 3 · Chúa tể Tro tàn · Giãn cách sinh | 0.8 | giây | `waves/2/entries/0/spawn_interval` |
| Đợt 3 · Chúa tể Tro tàn · Chờ trước khi sinh | 0 | giây | `waves/2/entries/0/start_delay` |
