---
tags: [thong-so, tu-dong]
---
# Thông số - Nhân vật

> [!info] Cách chỉnh
> Sửa số ở cột **Giá trị** → lưu → bảo AI **"áp dụng thông số"**. Không sửa cột **Mã**.
> Số thập phân dùng dấu chấm hoặc phẩy đều được (`0.5` = `0,5`). Dòng không có Mã chỉ để xem.
> Note này do công cụ tự sinh từ `data/*.tres` — xem [[00 Cách chỉnh thông số]].

3 lớp nhân vật người chơi. Kỹ năng của từng lớp: [[Thông số - Kỹ năng]].

## Chiến binh Bắc Âu · `norse_warrior`

%% res://data/characters/norse_warrior.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Chiến binh Bắc Âu |  | `display_name` |
| Máu tối đa | 120 |  | `base_stats/max_hp` |
| Tốc độ chạy | 140 | px/giây | `base_stats/move_speed` |
| Sức tấn công | 10 | nhân với Hệ số công của kỹ năng | `base_stats/attack_power` |
| Giáp | 1 | trừ thẳng vào mỗi đòn nhận (tối thiểu còn 1) | `base_stats/armor` |
| Tốc đánh | 1 | 1 = thường; 1.5 = đánh thường hồi nhanh hơn 50% | `base_stats/attack_speed` |
| Tỉ lệ chí mạng | 0.05 | 0.05 = 5% | `base_stats/crit_chance` |
| Sát thương chí mạng | 1.5 | 1.5 = 150% sát thương | `base_stats/crit_damage` |
| Cỡ kỹ năng | 0.8 | 0.4 = mọi đòn/kỹ năng to hơn 40% | `base_stats/skill_size` |
| Bất tử sau khi trúng đòn | 0.5 | giây | `invincibility_time` |
| Gia tốc | 2000 | px/giây² — cao = bẻ lái gắt | `acceleration` |
| Lướt: tốc độ | 480 | px/giây | `dash_speed` |
| Lướt: thời gian | 0.16 | giây | `dash_duration` |
| Lướt: hồi chiêu | 0.9 | giây | `dash_cooldown` |
| Lướt: bất tử | 0.25 | giây | `dash_invincibility` |
| Tự ngắm: góc | 40 | độ (chỉ khi dùng bàn phím) | `aim_assist_angle` |
| Tự ngắm: tầm | 360 | px | `aim_assist_range` |
| Đánh thường (J) | Chém | *(chỉ xem)* |  |
| Kỹ năng (K / L / I) | Đập đất, Vòng băng, Chém lửa | *(chỉ xem)* |  |
| Trang bị khởi đầu | Rìu Viking | *(chỉ xem)* |  |

## Chiến binh · `warrior`

%% res://data/characters/warrior.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Chiến binh |  | `display_name` |
| Máu tối đa | 100 |  | `base_stats/max_hp` |
| Tốc độ chạy | 95 | px/giây | `base_stats/move_speed` |
| Sức tấn công | 10 | nhân với Hệ số công của kỹ năng | `base_stats/attack_power` |
| Giáp | 0 | trừ thẳng vào mỗi đòn nhận (tối thiểu còn 1) | `base_stats/armor` |
| Tốc đánh | 1 | 1 = thường; 1.5 = đánh thường hồi nhanh hơn 50% | `base_stats/attack_speed` |
| Tỉ lệ chí mạng | 0.05 | 0.05 = 5% | `base_stats/crit_chance` |
| Sát thương chí mạng | 1.5 | 1.5 = 150% sát thương | `base_stats/crit_damage` |
| Bất tử sau khi trúng đòn | 0.5 | giây | `invincibility_time` |
| Gia tốc | 1400 | px/giây² — cao = bẻ lái gắt | `acceleration` |
| Lướt: tốc độ | 330 | px/giây | `dash_speed` |
| Lướt: thời gian | 0.16 | giây | `dash_duration` |
| Lướt: hồi chiêu | 0.9 | giây | `dash_cooldown` |
| Lướt: bất tử | 0.25 | giây | `dash_invincibility` |
| Tự ngắm: góc | 40 | độ (chỉ khi dùng bàn phím) | `aim_assist_angle` |
| Tự ngắm: tầm | 240 | px | `aim_assist_range` |
| Đánh thường (J) | Chém | *(chỉ xem)* |  |
| Kỹ năng (K / L / I) | Băng tiễn, Đập đất, Chém lửa | *(chỉ xem)* |  |
| Trang bị khởi đầu | Kiếm gỉ, Giáp da | *(chỉ xem)* |  |

## Pháp sư · `mage`

%% res://data/characters/mage.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Pháp sư |  | `display_name` |
| Máu tối đa | 75 |  | `base_stats/max_hp` |
| Tốc độ chạy | 90 | px/giây | `base_stats/move_speed` |
| Sức tấn công | 11 | nhân với Hệ số công của kỹ năng | `base_stats/attack_power` |
| Giáp | 0 | trừ thẳng vào mỗi đòn nhận (tối thiểu còn 1) | `base_stats/armor` |
| Tốc đánh | 1 | 1 = thường; 1.5 = đánh thường hồi nhanh hơn 50% | `base_stats/attack_speed` |
| Tỉ lệ chí mạng | 0.05 | 0.05 = 5% | `base_stats/crit_chance` |
| Sát thương chí mạng | 1.5 | 1.5 = 150% sát thương | `base_stats/crit_damage` |
| Bất tử sau khi trúng đòn | 0.5 | giây | `invincibility_time` |
| Gia tốc | 1400 | px/giây² — cao = bẻ lái gắt | `acceleration` |
| Lướt: tốc độ | 330 | px/giây | `dash_speed` |
| Lướt: thời gian | 0.16 | giây | `dash_duration` |
| Lướt: hồi chiêu | 0.9 | giây | `dash_cooldown` |
| Lướt: bất tử | 0.25 | giây | `dash_invincibility` |
| Tự ngắm: góc | 40 | độ (chỉ khi dùng bàn phím) | `aim_assist_angle` |
| Tự ngắm: tầm | 240 | px | `aim_assist_range` |
| Đánh thường (J) | Tia bí thuật | *(chỉ xem)* |  |
| Kỹ năng (K / L / I) | Cầu lửa, Sét chuỗi, Vòng băng | *(chỉ xem)* |  |
| Trang bị khởi đầu | — | *(chỉ xem)* |  |

## Thợ săn · `ranger`

%% res://data/characters/ranger.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Thợ săn |  | `display_name` |
| Máu tối đa | 85 |  | `base_stats/max_hp` |
| Tốc độ chạy | 102 | px/giây | `base_stats/move_speed` |
| Sức tấn công | 9 | nhân với Hệ số công của kỹ năng | `base_stats/attack_power` |
| Giáp | 0 | trừ thẳng vào mỗi đòn nhận (tối thiểu còn 1) | `base_stats/armor` |
| Tốc đánh | 1 | 1 = thường; 1.5 = đánh thường hồi nhanh hơn 50% | `base_stats/attack_speed` |
| Tỉ lệ chí mạng | 0.15 | 0.05 = 5% | `base_stats/crit_chance` |
| Sát thương chí mạng | 1.5 | 1.5 = 150% sát thương | `base_stats/crit_damage` |
| Bất tử sau khi trúng đòn | 0.5 | giây | `invincibility_time` |
| Gia tốc | 1400 | px/giây² — cao = bẻ lái gắt | `acceleration` |
| Lướt: tốc độ | 330 | px/giây | `dash_speed` |
| Lướt: thời gian | 0.16 | giây | `dash_duration` |
| Lướt: hồi chiêu | 0.9 | giây | `dash_cooldown` |
| Lướt: bất tử | 0.25 | giây | `dash_invincibility` |
| Tự ngắm: góc | 40 | độ (chỉ khi dùng bàn phím) | `aim_assist_angle` |
| Tự ngắm: tầm | 240 | px | `aim_assist_range` |
| Đánh thường (J) | Mũi tên | *(chỉ xem)* |  |
| Kỹ năng (K / L / I) | Mưa tên, Tên độc, Tên sét | *(chỉ xem)* |  |
| Trang bị khởi đầu | Giáp da | *(chỉ xem)* |  |

## Samurai · `samurai`

%% res://data/characters/samurai.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Samurai |  | `display_name` |
| Máu tối đa | 90 |  | `base_stats/max_hp` |
| Tốc độ chạy | 100 | px/giây | `base_stats/move_speed` |
| Sức tấn công | 12 | nhân với Hệ số công của kỹ năng | `base_stats/attack_power` |
| Giáp | 1 | trừ thẳng vào mỗi đòn nhận (tối thiểu còn 1) | `base_stats/armor` |
| Tốc đánh | 1 | 1 = thường; 1.5 = đánh thường hồi nhanh hơn 50% | `base_stats/attack_speed` |
| Tỉ lệ chí mạng | 0.12 | 0.05 = 5% | `base_stats/crit_chance` |
| Sát thương chí mạng | 1.75 | 1.5 = 150% sát thương | `base_stats/crit_damage` |
| Bất tử sau khi trúng đòn | 0.5 | giây | `invincibility_time` |
| Gia tốc | 1400 | px/giây² — cao = bẻ lái gắt | `acceleration` |
| Lướt: tốc độ | 360 | px/giây | `dash_speed` |
| Lướt: thời gian | 0.15 | giây | `dash_duration` |
| Lướt: hồi chiêu | 0.8 | giây | `dash_cooldown` |
| Lướt: bất tử | 0.25 | giây | `dash_invincibility` |
| Tự ngắm: góc | 40 | độ (chỉ khi dùng bàn phím) | `aim_assist_angle` |
| Tự ngắm: tầm | 240 | px | `aim_assist_range` |
| Đánh thường (J) | Trảm | *(chỉ xem)* |  |
| Kỹ năng (K / L / I) | Kiếm khí, Thiểm ảnh trảm, Thần võ | *(chỉ xem)* |  |
| Trang bị khởi đầu | — | *(chỉ xem)* |  |

## A (Pixel Forge) · `hero_a`

%% res://data/characters/hero_a.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | A (Pixel Forge) |  | `display_name` |
| Máu tối đa | 100 |  | `base_stats/max_hp` |
| Tốc độ chạy | 95 | px/giây | `base_stats/move_speed` |
| Sức tấn công | 10 | nhân với Hệ số công của kỹ năng | `base_stats/attack_power` |
| Giáp | 0 | trừ thẳng vào mỗi đòn nhận (tối thiểu còn 1) | `base_stats/armor` |
| Tốc đánh | 1 | 1 = thường; 1.5 = đánh thường hồi nhanh hơn 50% | `base_stats/attack_speed` |
| Tỉ lệ chí mạng | 0.05 | 0.05 = 5% | `base_stats/crit_chance` |
| Sát thương chí mạng | 1.5 | 1.5 = 150% sát thương | `base_stats/crit_damage` |
| Bất tử sau khi trúng đòn | 0.5 | giây | `invincibility_time` |
| Gia tốc | 1400 | px/giây² — cao = bẻ lái gắt | `acceleration` |
| Lướt: tốc độ | 330 | px/giây | `dash_speed` |
| Lướt: thời gian | 0.16 | giây | `dash_duration` |
| Lướt: hồi chiêu | 0.9 | giây | `dash_cooldown` |
| Lướt: bất tử | 0.25 | giây | `dash_invincibility` |
| Tự ngắm: góc | 40 | độ (chỉ khi dùng bàn phím) | `aim_assist_angle` |
| Tự ngắm: tầm | 240 | px | `aim_assist_range` |
| Đánh thường (J) | Chém | *(chỉ xem)* |  |
| Kỹ năng (K / L / I) | Băng tiễn, Đập đất, Chém lửa | *(chỉ xem)* |  |
| Trang bị khởi đầu | Kiếm gỉ, Giáp da | *(chỉ xem)* |  |
