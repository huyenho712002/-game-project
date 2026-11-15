---
tags: [thong-so, tu-dong]
---
# Thông số - Khác

> [!info] Cách chỉnh
> Sửa số ở cột **Giá trị** → lưu → bảo AI **"áp dụng thông số"**. Không sửa cột **Mã**.
> Số thập phân dùng dấu chấm hoặc phẩy đều được (`0.5` = `0,5`). Dòng không có Mã chỉ để xem.
> Note này do công cụ tự sinh từ `data/*.tres` — xem [[00 Cách chỉnh thông số]].

## Cảm giác đánh (rung, khựng hình)

%% res://data/feel/game_feel.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Người chơi trúng đòn: rung | 4 | px | `player_hurt_shake` |
| Người chơi trúng đòn: thời gian rung | 0.25 | giây | `player_hurt_shake_time` |
| Người chơi trúng đòn: khựng hình | 0.07 | giây | `player_hurt_hitstop` |
| Đòn nặng từ | 18 | sát thương ≥ số này mới khựng/rung | `heavy_hit_damage` |
| Đòn nặng: khựng hình | 0.035 | giây | `heavy_hit_hitstop` |
| Đòn nặng: rung | 1.5 | px | `heavy_hit_shake` |
| Đòn nặng: thời gian rung | 0.1 | giây | `heavy_hit_shake_time` |
| Giết quái: rung | 1.2 | px | `kill_shake` |
| Giết quái: thời gian rung | 0.12 | giây | `kill_shake_time` |
| Quái lớn khi EXP ≥ | 15 |  | `big_kill_exp` |
| Giết quái lớn: rung | 6 | px | `big_kill_shake` |
| Giết quái lớn: thời gian rung | 0.5 | giây | `big_kill_shake_time` |
| Giết quái lớn: khựng hình | 0.15 | giây | `big_kill_hitstop` |
| Tốc độ game khi khựng | 0.05 | 0.05 = chậm còn 5% | `hitstop_time_scale` |
| Giãn cách khựng tối thiểu | 0.12 | giây | `hitstop_min_interval` |
| Phản ứng nguyên tố: rung | 2.5 | px | `reaction_shake` |
| Phản ứng nguyên tố: thời gian rung | 0.18 | giây | `reaction_shake_time` |
| Lướt: rung | 0.8 | px | `dash_shake` |
| Lướt: thời gian rung | 0.08 | giây | `dash_shake_time` |

## Ngọc EXP và vật phẩm rơi

%% res://data/pickups/pickups.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Giá trị ngọc EXP lớn | 5 | EXP | `big_exp_value` |
| Số ngọc tối đa mỗi quái | 8 |  | `max_orbs_per_enemy` |
| Tốc độ văng ra | 70 | px/giây | `pop_speed` |
| Gia tốc hút | 900 | px/giây² | `magnet_acceleration` |
| Tốc độ hút tối đa | 420 | px/giây | `magnet_max_speed` |
| Khoảng cách nhặt | 8 | px | `collect_distance` |

## Âm thanh

%% res://data/audio/sound_bank.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Âm lượng nhạc nền gốc | 0.55 | 0–1 | `music_volume` |
| Chống lặp âm | 0.05 | giây giữa 2 lần phát cùng 1 âm | `repeat_cooldown` |
| Số âm cùng lúc tối đa | 16 |  | `max_voices` |

## NPC

### Ẩn sĩ đầm lầy · `hermit`

%% res://data/npcs/hermit.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Ẩn sĩ đầm lầy |  | `display_name` |
| Dịch vụ | blessing | chọn: none, heal, blessing | `service` |
| Hồi máu | 0.5 | 0.5 = 50% máu tối đa | `heal_ratio` |
| Số lần dùng | 1 |  | `uses` |
| Câu mời | Nhận phước lành của đầm lầy? (+25% tấn công, +10% tốc chạy) |  | `offer_text` |
| Ban phước | Phước lành đầm lầy | *(chỉ xem)* |  |

### Bà Đồng · `seer`

%% res://data/npcs/seer.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Bà Đồng |  | `display_name` |
| Dịch vụ | heal | chọn: none, heal, blessing | `service` |
| Hồi máu | 0.6 | 0.5 = 50% máu tối đa | `heal_ratio` |
| Số lần dùng | 1 |  | `uses` |
| Câu mời | Để ta chữa thương cho ngươi nhé? (hồi 60% máu, 1 lần) |  | `offer_text` |
