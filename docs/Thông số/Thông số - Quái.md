---
tags: [thong-so, tu-dong]
---
# Thông số - Quái

> [!info] Cách chỉnh
> Sửa số ở cột **Giá trị** → lưu → bảo AI **"áp dụng thông số"**. Không sửa cột **Mã**.
> Số thập phân dùng dấu chấm hoặc phẩy đều được (`0.5` = `0,5`). Dòng không có Mã chỉ để xem.
> Note này do công cụ tự sinh từ `data/*.tres` — xem [[00 Cách chỉnh thông số]].

Quái không chí mạng (0%) trừ khi đặt Tỉ lệ chí mạng. Đợt quái của từng đấu trường: [[Thông số - Đấu trường]].

## Slime lửa · `ember_slime`

%% res://data/enemies/ember_slime.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Slime lửa |  | `display_name` |
| Hạng | small | chọn: small, normal, elite, mini_boss, boss | `tier` |
| Máu tối đa | 22 |  | `base_stats/max_hp` |
| Tốc độ chạy | 62 | px/giây | `base_stats/move_speed` |
| Sức tấn công | 10 | dùng cho kỹ năng của quái | `base_stats/attack_power` |
| Giáp | 0 | trừ thẳng vào mỗi đòn nhận | `base_stats/armor` |
| EXP rơi ra | 2 |  | `exp_reward` |
| Sát thương chạm | 6 |  | `contact_damage` |
| Đẩy lùi khi chạm | 30 | px/giây | `contact_knockback` |
| Chạm gây hiệu ứng | Bỏng | *(chỉ xem)* |  |

## Slime · `slime`

%% res://data/enemies/slime.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Slime |  | `display_name` |
| Hạng | small | chọn: small, normal, elite, mini_boss, boss | `tier` |
| Máu tối đa | 15 |  | `base_stats/max_hp` |
| Tốc độ chạy | 45 | px/giây | `base_stats/move_speed` |
| Sức tấn công | 0 | dùng cho kỹ năng của quái | `base_stats/attack_power` |
| Giáp | 0 | trừ thẳng vào mỗi đòn nhận | `base_stats/armor` |
| EXP rơi ra | 1 |  | `exp_reward` |
| Sát thương chạm | 6 |  | `contact_damage` |
| Đẩy lùi khi chạm | 0 | px/giây | `contact_knockback` |

## Slime độc · `venom_slime`

%% res://data/enemies/venom_slime.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Slime độc |  | `display_name` |
| Hạng | small | chọn: small, normal, elite, mini_boss, boss | `tier` |
| Máu tối đa | 22 |  | `base_stats/max_hp` |
| Tốc độ chạy | 50 | px/giây | `base_stats/move_speed` |
| Sức tấn công | 0 | dùng cho kỹ năng của quái | `base_stats/attack_power` |
| Giáp | 0 | trừ thẳng vào mỗi đòn nhận | `base_stats/armor` |
| EXP rơi ra | 2 |  | `exp_reward` |
| Sát thương chạm | 4 |  | `contact_damage` |
| Đẩy lùi khi chạm | 0 | px/giây | `contact_knockback` |
| Chạm gây hiệu ứng | Trúng độc | *(chỉ xem)* |  |

## Draugr · `draugr`

%% res://data/enemies/draugr.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Draugr |  | `display_name` |
| Hạng | normal | chọn: small, normal, elite, mini_boss, boss | `tier` |
| Máu tối đa | 40 |  | `base_stats/max_hp` |
| Tốc độ chạy | 70 | px/giây | `base_stats/move_speed` |
| Sức tấn công | 0 | dùng cho kỹ năng của quái | `base_stats/attack_power` |
| Giáp | 1 | trừ thẳng vào mỗi đòn nhận | `base_stats/armor` |
| EXP rơi ra | 3 |  | `exp_reward` |
| Sát thương chạm | 3 |  | `contact_damage` |
| Đẩy lùi khi chạm | 110 | px/giây | `contact_knockback` |
| Tỉ lệ rơi trang bị | 0.04 | 0.3 = 30% | `loot_chance` |
| Kỹ năng | Chém rỉ sét | *(chỉ xem)* |  |
| Có thể rơi | Kiếm Rune, Khiên tròn | *(chỉ xem)* |  |

## Quỷ đói · `ghoul`

%% res://data/enemies/ghoul.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Quỷ đói |  | `display_name` |
| Hạng | normal | chọn: small, normal, elite, mini_boss, boss | `tier` |
| Máu tối đa | 48 |  | `base_stats/max_hp` |
| Tốc độ chạy | 50 | px/giây | `base_stats/move_speed` |
| Sức tấn công | 10 | dùng cho kỹ năng của quái | `base_stats/attack_power` |
| Giáp | 1 | trừ thẳng vào mỗi đòn nhận | `base_stats/armor` |
| EXP rơi ra | 5 |  | `exp_reward` |
| Sát thương chạm | 14 |  | `contact_damage` |
| Đẩy lùi khi chạm | 180 | px/giây | `contact_knockback` |

## Bộ xương · `skeleton`

%% res://data/enemies/skeleton.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Bộ xương |  | `display_name` |
| Hạng | normal | chọn: small, normal, elite, mini_boss, boss | `tier` |
| Máu tối đa | 35 |  | `base_stats/max_hp` |
| Tốc độ chạy | 55 | px/giây | `base_stats/move_speed` |
| Sức tấn công | 0 | dùng cho kỹ năng của quái | `base_stats/attack_power` |
| Giáp | 1 | trừ thẳng vào mỗi đòn nhận | `base_stats/armor` |
| EXP rơi ra | 3 |  | `exp_reward` |
| Sát thương chạm | 9 |  | `contact_damage` |
| Đẩy lùi khi chạm | 60 | px/giây | `contact_knockback` |

## Cung thủ xương · `skeleton_archer`

%% res://data/enemies/skeleton_archer.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Cung thủ xương |  | `display_name` |
| Hạng | normal | chọn: small, normal, elite, mini_boss, boss | `tier` |
| Máu tối đa | 26 |  | `base_stats/max_hp` |
| Tốc độ chạy | 48 | px/giây | `base_stats/move_speed` |
| Sức tấn công | 10 | dùng cho kỹ năng của quái | `base_stats/attack_power` |
| Giáp | 0 | trừ thẳng vào mỗi đòn nhận | `base_stats/armor` |
| EXP rơi ra | 4 |  | `exp_reward` |
| Sát thương chạm | 5 |  | `contact_damage` |
| Đẩy lùi khi chạm | 40 | px/giây | `contact_knockback` |
| Kỹ năng | Tên xương | *(chỉ xem)* |  |

## Kỵ sĩ xương · `bone_knight`

%% res://data/enemies/bone_knight.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Kỵ sĩ xương |  | `display_name` |
| Hạng | elite | chọn: small, normal, elite, mini_boss, boss | `tier` |
| Máu tối đa | 260 |  | `base_stats/max_hp` |
| Tốc độ chạy | 42 | px/giây | `base_stats/move_speed` |
| Sức tấn công | 0 | dùng cho kỹ năng của quái | `base_stats/attack_power` |
| Giáp | 3 | trừ thẳng vào mỗi đòn nhận | `base_stats/armor` |
| EXP rơi ra | 15 |  | `exp_reward` |
| Sát thương chạm | 18 |  | `contact_damage` |
| Đẩy lùi khi chạm | 140 | px/giây | `contact_knockback` |
| Tỉ lệ rơi trang bị | 1 | 0.3 = 30% | `loot_chance` |
| Có thể rơi | Mũ sắt, Giáp xương, Lưỡi lửa, Áo choàng gió | *(chỉ xem)* |  |

## Thủ lĩnh Draugr · `draugr_chieftain`

%% res://data/enemies/draugr_chieftain.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Thủ lĩnh Draugr |  | `display_name` |
| Hạng | elite | chọn: small, normal, elite, mini_boss, boss | `tier` |
| Máu tối đa | 240 |  | `base_stats/max_hp` |
| Tốc độ chạy | 64 | px/giây | `base_stats/move_speed` |
| Sức tấn công | 0 | dùng cho kỹ năng của quái | `base_stats/attack_power` |
| Giáp | 3 | trừ thẳng vào mỗi đòn nhận | `base_stats/armor` |
| EXP rơi ra | 15 |  | `exp_reward` |
| Sát thương chạm | 16 |  | `contact_damage` |
| Đẩy lùi khi chạm | 220 | px/giây | `contact_knockback` |
| Tỉ lệ rơi trang bị | 1 | 0.3 = 30% | `loot_chance` |
| Có thể rơi | Kiếm Rune, Khiên tròn, Mũ sừng | *(chỉ xem)* |  |

## Chúa tể Tro tàn · `ash_lord`

%% res://data/enemies/ash_lord.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Chúa tể Tro tàn |  | `display_name` |
| Hạng | boss | chọn: small, normal, elite, mini_boss, boss | `tier` |
| Máu tối đa | 1400 |  | `base_stats/max_hp` |
| Tốc độ chạy | 38 | px/giây | `base_stats/move_speed` |
| Sức tấn công | 10 | dùng cho kỹ năng của quái | `base_stats/attack_power` |
| Giáp | 4 | trừ thẳng vào mỗi đòn nhận | `base_stats/armor` |
| EXP rơi ra | 60 |  | `exp_reward` |
| Sát thương chạm | 22 |  | `contact_damage` |
| Đẩy lùi khi chạm | 220 | px/giây | `contact_knockback` |
| Tỉ lệ rơi trang bị | 1 | 0.3 = 30% | `loot_chance` |
| Kỹ năng | Nện tro, Loạt cầu lửa, Vòng tro | *(chỉ xem)* |  |
| Có thể rơi | Lưỡi lửa, Áo choàng gió | *(chỉ xem)* |  |
| Pha 1 · Tên pha | Thức tỉnh |  | `phases/0/display_name` |
| Pha 1 · Bắt đầu khi máu còn | 1 | 0.5 = 50% | `phases/0/hp_ratio` |
| Pha 1 · Nhân tốc độ chạy | 1 |  | `phases/0/move_speed_multiplier` |
| Pha 1 · Kỹ năng dùng | 0, 1 | số thứ tự kỹ năng (0, 1, 2...) cách nhau dấu phẩy | `phases/0/skill_slots` |
| Pha 1 · Giãn cách ra chiêu | 2.6 | giây | `phases/0/cast_interval` |
| Pha 1 · Số quái triệu hồi | 0 |  | `phases/0/summon_count` |
| Pha 1 · Giãn cách triệu hồi | 8 | giây | `phases/0/summon_interval` |
| Pha 2 · Tên pha | Cuồng nộ |  | `phases/1/display_name` |
| Pha 2 · Bắt đầu khi máu còn | 0.6 | 0.5 = 50% | `phases/1/hp_ratio` |
| Pha 2 · Nhân tốc độ chạy | 1.25 |  | `phases/1/move_speed_multiplier` |
| Pha 2 · Kỹ năng dùng | 0, 1, 2 | số thứ tự kỹ năng (0, 1, 2...) cách nhau dấu phẩy | `phases/1/skill_slots` |
| Pha 2 · Giãn cách ra chiêu | 2 | giây | `phases/1/cast_interval` |
| Pha 2 · Số quái triệu hồi | 3 |  | `phases/1/summon_count` |
| Pha 2 · Giãn cách triệu hồi | 9 | giây | `phases/1/summon_interval` |
| Pha 2 · Triệu hồi | Slime lửa | *(chỉ xem)* |  |
| Pha 3 · Tên pha | Tro tàn bùng cháy |  | `phases/2/display_name` |
| Pha 3 · Bắt đầu khi máu còn | 0.25 | 0.5 = 50% | `phases/2/hp_ratio` |
| Pha 3 · Nhân tốc độ chạy | 1.5 |  | `phases/2/move_speed_multiplier` |
| Pha 3 · Kỹ năng dùng | 0, 1, 2, 2 | số thứ tự kỹ năng (0, 1, 2...) cách nhau dấu phẩy | `phases/2/skill_slots` |
| Pha 3 · Giãn cách ra chiêu | 1.3 | giây | `phases/2/cast_interval` |
| Pha 3 · Số quái triệu hồi | 2 |  | `phases/2/summon_count` |
| Pha 3 · Giãn cách triệu hồi | 7 | giây | `phases/2/summon_interval` |
| Pha 3 · Triệu hồi | Slime lửa | *(chỉ xem)* |  |

## Jötunn Băng · `frost_jotunn`

%% res://data/enemies/frost_jotunn.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Jötunn Băng |  | `display_name` |
| Hạng | boss | chọn: small, normal, elite, mini_boss, boss | `tier` |
| Máu tối đa | 1100 |  | `base_stats/max_hp` |
| Tốc độ chạy | 50 | px/giây | `base_stats/move_speed` |
| Sức tấn công | 10 | dùng cho kỹ năng của quái | `base_stats/attack_power` |
| Giáp | 3 | trừ thẳng vào mỗi đòn nhận | `base_stats/armor` |
| EXP rơi ra | 60 |  | `exp_reward` |
| Sát thương chạm | 20 |  | `contact_damage` |
| Đẩy lùi khi chạm | 320 | px/giây | `contact_knockback` |
| Tỉ lệ rơi trang bị | 1 | 0.3 = 30% | `loot_chance` |
| Kỹ năng | Nện băng, Vòng mảnh băng, Vòng băng | *(chỉ xem)* |  |
| Có thể rơi | Kiếm Rune, Bùa Mjölnir | *(chỉ xem)* |  |
| Luôn rơi | Đá Rune Băng | *(chỉ xem)* |  |
| Pha 1 · Tên pha | Thức giấc |  | `phases/0/display_name` |
| Pha 1 · Bắt đầu khi máu còn | 1 | 0.5 = 50% | `phases/0/hp_ratio` |
| Pha 1 · Nhân tốc độ chạy | 1 |  | `phases/0/move_speed_multiplier` |
| Pha 1 · Kỹ năng dùng | 0, 1 | số thứ tự kỹ năng (0, 1, 2...) cách nhau dấu phẩy | `phases/0/skill_slots` |
| Pha 1 · Giãn cách ra chiêu | 2.8 | giây | `phases/0/cast_interval` |
| Pha 1 · Số quái triệu hồi | 0 |  | `phases/0/summon_count` |
| Pha 1 · Giãn cách triệu hồi | 8 | giây | `phases/0/summon_interval` |
| Pha 2 · Tên pha | Bão tuyết |  | `phases/1/display_name` |
| Pha 2 · Bắt đầu khi máu còn | 0.6 | 0.5 = 50% | `phases/1/hp_ratio` |
| Pha 2 · Nhân tốc độ chạy | 1.2 |  | `phases/1/move_speed_multiplier` |
| Pha 2 · Kỹ năng dùng | 0, 1, 2 | số thứ tự kỹ năng (0, 1, 2...) cách nhau dấu phẩy | `phases/1/skill_slots` |
| Pha 2 · Giãn cách ra chiêu | 2.1 | giây | `phases/1/cast_interval` |
| Pha 2 · Số quái triệu hồi | 3 |  | `phases/1/summon_count` |
| Pha 2 · Giãn cách triệu hồi | 9 | giây | `phases/1/summon_interval` |
| Pha 2 · Triệu hồi | Draugr | *(chỉ xem)* |  |
| Pha 3 · Tên pha | Cơn thịnh nộ băng giá |  | `phases/2/display_name` |
| Pha 3 · Bắt đầu khi máu còn | 0.25 | 0.5 = 50% | `phases/2/hp_ratio` |
| Pha 3 · Nhân tốc độ chạy | 1.45 |  | `phases/2/move_speed_multiplier` |
| Pha 3 · Kỹ năng dùng | 0, 1, 1, 2 | số thứ tự kỹ năng (0, 1, 2...) cách nhau dấu phẩy | `phases/2/skill_slots` |
| Pha 3 · Giãn cách ra chiêu | 1.4 | giây | `phases/2/cast_interval` |
| Pha 3 · Số quái triệu hồi | 2 |  | `phases/2/summon_count` |
| Pha 3 · Giãn cách triệu hồi | 7 | giây | `phases/2/summon_interval` |
| Pha 3 · Triệu hồi | Draugr | *(chỉ xem)* |  |
