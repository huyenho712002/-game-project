---
tags: [thong-so, tu-dong]
---
# Thông số - Trang bị

> [!info] Cách chỉnh
> Sửa số ở cột **Giá trị** → lưu → bảo AI **"áp dụng thông số"**. Không sửa cột **Mã**.
> Số thập phân dùng dấu chấm hoặc phẩy đều được (`0.5` = `0,5`). Dòng không có Mã chỉ để xem.
> Note này do công cụ tự sinh từ `data/*.tres` — xem [[00 Cách chỉnh thông số]].

## Giáp xương · `bone_armor`

%% res://data/equipment/bone_armor.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Giáp xương |  | `display_name` |
| Ô trang bị | armor | chọn: weapon, armor, helmet, accessory | `slot` |
| Mô tả | +30 máu, +1 giáp |  | `description` |
| Chỉ số #1 | max_hp | Máu tối đa · chọn: max_hp, move_speed, attack_power, armor, attack_speed, pickup_radius, skill_haste, crit_chance, crit_damage, skill_size | `modifiers/0/stat` |
| #1 cộng thẳng | 30 | +5 = cộng 5 điểm | `modifiers/0/flat` |
| #1 cộng % | 0 | 0.2 = +20%, -0.4 = -40% | `modifiers/0/percent` |
| Chỉ số #2 | armor | Giáp · chọn: max_hp, move_speed, attack_power, armor, attack_speed, pickup_radius, skill_haste, crit_chance, crit_damage, skill_size | `modifiers/1/stat` |
| #2 cộng thẳng | 1 | +5 = cộng 5 điểm | `modifiers/1/flat` |
| #2 cộng % | 0 | 0.2 = +20%, -0.4 = -40% | `modifiers/1/percent` |
| Lấy ở đâu | rơi từ: Kỵ sĩ xương | *(chỉ xem)* |  |

## Lưỡi lửa · `flame_blade`

%% res://data/equipment/flame_blade.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Lưỡi lửa |  | `display_name` |
| Ô trang bị | weapon | chọn: weapon, armor, helmet, accessory | `slot` |
| Mô tả | +7 tấn công, +10% tốc đánh |  | `description` |
| Chỉ số #1 | attack_power | Sức tấn công · chọn: max_hp, move_speed, attack_power, armor, attack_speed, pickup_radius, skill_haste, crit_chance, crit_damage, skill_size | `modifiers/0/stat` |
| #1 cộng thẳng | 7 | +5 = cộng 5 điểm | `modifiers/0/flat` |
| #1 cộng % | 0 | 0.2 = +20%, -0.4 = -40% | `modifiers/0/percent` |
| Chỉ số #2 | attack_speed | Tốc đánh · chọn: max_hp, move_speed, attack_power, armor, attack_speed, pickup_radius, skill_haste, crit_chance, crit_damage, skill_size | `modifiers/1/stat` |
| #2 cộng thẳng | 0 | +5 = cộng 5 điểm | `modifiers/1/flat` |
| #2 cộng % | 0.1 | 0.2 = +20%, -0.4 = -40% | `modifiers/1/percent` |
| Lấy ở đâu | rơi từ: Kỵ sĩ xương, rơi từ: Chúa tể Tro tàn | *(chỉ xem)* |  |

## Mũ sừng · `horned_helmet`

%% res://data/equipment/horned_helmet.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Mũ sừng |  | `display_name` |
| Ô trang bị | helmet | chọn: weapon, armor, helmet, accessory | `slot` |
| Mô tả | +2 giáp, +15 máu |  | `description` |
| Chỉ số #1 | armor | Giáp · chọn: max_hp, move_speed, attack_power, armor, attack_speed, pickup_radius, skill_haste, crit_chance, crit_damage, skill_size | `modifiers/0/stat` |
| #1 cộng thẳng | 2 | +5 = cộng 5 điểm | `modifiers/0/flat` |
| #1 cộng % | 0 | 0.2 = +20%, -0.4 = -40% | `modifiers/0/percent` |
| Chỉ số #2 | max_hp | Máu tối đa · chọn: max_hp, move_speed, attack_power, armor, attack_speed, pickup_radius, skill_haste, crit_chance, crit_damage, skill_size | `modifiers/1/stat` |
| #2 cộng thẳng | 15 | +5 = cộng 5 điểm | `modifiers/1/flat` |
| #2 cộng % | 0 | 0.2 = +20%, -0.4 = -40% | `modifiers/1/percent` |
| Lấy ở đâu | rơi từ: Thủ lĩnh Draugr | *(chỉ xem)* |  |

## Mũ sắt · `iron_helmet`

%% res://data/equipment/iron_helmet.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Mũ sắt |  | `display_name` |
| Ô trang bị | helmet | chọn: weapon, armor, helmet, accessory | `slot` |
| Mô tả | +3 giáp |  | `description` |
| Chỉ số #1 | armor | Giáp · chọn: max_hp, move_speed, attack_power, armor, attack_speed, pickup_radius, skill_haste, crit_chance, crit_damage, skill_size | `modifiers/0/stat` |
| #1 cộng thẳng | 3 | +5 = cộng 5 điểm | `modifiers/0/flat` |
| #1 cộng % | 0 | 0.2 = +20%, -0.4 = -40% | `modifiers/0/percent` |
| Lấy ở đâu | rơi từ: Kỵ sĩ xương | *(chỉ xem)* |  |

## Giáp da · `leather_armor`

%% res://data/equipment/leather_armor.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Giáp da |  | `display_name` |
| Ô trang bị | armor | chọn: weapon, armor, helmet, accessory | `slot` |
| Mô tả |  |  | `description` |
| Chỉ số #1 | armor | Giáp · chọn: max_hp, move_speed, attack_power, armor, attack_speed, pickup_radius, skill_haste, crit_chance, crit_damage, skill_size | `modifiers/0/stat` |
| #1 cộng thẳng | 1 | +5 = cộng 5 điểm | `modifiers/0/flat` |
| #1 cộng % | 0 | 0.2 = +20%, -0.4 = -40% | `modifiers/0/percent` |
| Chỉ số #2 | max_hp | Máu tối đa · chọn: max_hp, move_speed, attack_power, armor, attack_speed, pickup_radius, skill_haste, crit_chance, crit_damage, skill_size | `modifiers/1/stat` |
| #2 cộng thẳng | 10 | +5 = cộng 5 điểm | `modifiers/1/flat` |
| #2 cộng % | 0 | 0.2 = +20%, -0.4 = -40% | `modifiers/1/percent` |
| Lấy ở đâu | khởi đầu: Chiến binh, khởi đầu: Thợ săn, khởi đầu: A (Pixel Forge) | *(chỉ xem)* |  |

## Bùa Mjölnir · `mjolnir_amulet`

%% res://data/equipment/mjolnir_amulet.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Bùa Mjölnir |  | `display_name` |
| Ô trang bị | accessory | chọn: weapon, armor, helmet, accessory | `slot` |
| Mô tả | +15% tốc đánh, +5% chí mạng |  | `description` |
| Chỉ số #1 | attack_speed | Tốc đánh · chọn: max_hp, move_speed, attack_power, armor, attack_speed, pickup_radius, skill_haste, crit_chance, crit_damage, skill_size | `modifiers/0/stat` |
| #1 cộng thẳng | 0 | +5 = cộng 5 điểm | `modifiers/0/flat` |
| #1 cộng % | 0.15 | 0.2 = +20%, -0.4 = -40% | `modifiers/0/percent` |
| Chỉ số #2 | crit_chance | Tỉ lệ chí mạng · chọn: max_hp, move_speed, attack_power, armor, attack_speed, pickup_radius, skill_haste, crit_chance, crit_damage, skill_size | `modifiers/1/stat` |
| #2 cộng thẳng | 0.05 | +5 = cộng 5 điểm | `modifiers/1/flat` |
| #2 cộng % | 0 | 0.2 = +20%, -0.4 = -40% | `modifiers/1/percent` |
| Lấy ở đâu | rơi từ: Jötunn Băng | *(chỉ xem)* |  |

## Khiên tròn · `round_shield`

%% res://data/equipment/round_shield.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Khiên tròn |  | `display_name` |
| Ô trang bị | armor | chọn: weapon, armor, helmet, accessory | `slot` |
| Mô tả | +3 giáp, +25 máu |  | `description` |
| Chỉ số #1 | armor | Giáp · chọn: max_hp, move_speed, attack_power, armor, attack_speed, pickup_radius, skill_haste, crit_chance, crit_damage, skill_size | `modifiers/0/stat` |
| #1 cộng thẳng | 3 | +5 = cộng 5 điểm | `modifiers/0/flat` |
| #1 cộng % | 0 | 0.2 = +20%, -0.4 = -40% | `modifiers/0/percent` |
| Chỉ số #2 | max_hp | Máu tối đa · chọn: max_hp, move_speed, attack_power, armor, attack_speed, pickup_radius, skill_haste, crit_chance, crit_damage, skill_size | `modifiers/1/stat` |
| #2 cộng thẳng | 25 | +5 = cộng 5 điểm | `modifiers/1/flat` |
| #2 cộng % | 0 | 0.2 = +20%, -0.4 = -40% | `modifiers/1/percent` |
| Lấy ở đâu | rơi từ: Draugr, rơi từ: Thủ lĩnh Draugr | *(chỉ xem)* |  |

## Đá Rune Băng · `rune_stone`

%% res://data/equipment/rune_stone.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Đá Rune Băng |  | `display_name` |
| Ô trang bị | accessory | chọn: weapon, armor, helmet, accessory | `slot` |
| Mô tả | Chiến lợi phẩm của Jötunn Băng — chìa khoá mở bản đồ tiếp theo. +25% sát thương chí mạng |  | `description` |
| Chỉ số #1 | crit_damage | Sát thương chí mạng · chọn: max_hp, move_speed, attack_power, armor, attack_speed, pickup_radius, skill_haste, crit_chance, crit_damage, skill_size | `modifiers/0/stat` |
| #1 cộng thẳng | 0.25 | +5 = cộng 5 điểm | `modifiers/0/flat` |
| #1 cộng % | 0 | 0.2 = +20%, -0.4 = -40% | `modifiers/0/percent` |
| Lấy ở đâu | — | *(chỉ xem)* |  |

## Kiếm Rune · `rune_sword`

%% res://data/equipment/rune_sword.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Kiếm Rune |  | `display_name` |
| Ô trang bị | weapon | chọn: weapon, armor, helmet, accessory | `slot` |
| Mô tả | +9 tấn công, +8% chí mạng |  | `description` |
| Chỉ số #1 | attack_power | Sức tấn công · chọn: max_hp, move_speed, attack_power, armor, attack_speed, pickup_radius, skill_haste, crit_chance, crit_damage, skill_size | `modifiers/0/stat` |
| #1 cộng thẳng | 9 | +5 = cộng 5 điểm | `modifiers/0/flat` |
| #1 cộng % | 0 | 0.2 = +20%, -0.4 = -40% | `modifiers/0/percent` |
| Chỉ số #2 | crit_chance | Tỉ lệ chí mạng · chọn: max_hp, move_speed, attack_power, armor, attack_speed, pickup_radius, skill_haste, crit_chance, crit_damage, skill_size | `modifiers/1/stat` |
| #2 cộng thẳng | 0.08 | +5 = cộng 5 điểm | `modifiers/1/flat` |
| #2 cộng % | 0 | 0.2 = +20%, -0.4 = -40% | `modifiers/1/percent` |
| Lấy ở đâu | rơi từ: Draugr, rơi từ: Thủ lĩnh Draugr, rơi từ: Jötunn Băng | *(chỉ xem)* |  |

## Kiếm gỉ · `rusty_sword`

%% res://data/equipment/rusty_sword.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Kiếm gỉ |  | `display_name` |
| Ô trang bị | weapon | chọn: weapon, armor, helmet, accessory | `slot` |
| Mô tả |  |  | `description` |
| Chỉ số #1 | attack_power | Sức tấn công · chọn: max_hp, move_speed, attack_power, armor, attack_speed, pickup_radius, skill_haste, crit_chance, crit_damage, skill_size | `modifiers/0/stat` |
| #1 cộng thẳng | 4 | +5 = cộng 5 điểm | `modifiers/0/flat` |
| #1 cộng % | 0 | 0.2 = +20%, -0.4 = -40% | `modifiers/0/percent` |
| Lấy ở đâu | khởi đầu: Chiến binh, khởi đầu: A (Pixel Forge) | *(chỉ xem)* |  |

## Rìu Viking · `viking_axe`

%% res://data/equipment/viking_axe.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Rìu Viking |  | `display_name` |
| Ô trang bị | weapon | chọn: weapon, armor, helmet, accessory | `slot` |
| Mô tả | +6 tấn công |  | `description` |
| Chỉ số #1 | attack_power | Sức tấn công · chọn: max_hp, move_speed, attack_power, armor, attack_speed, pickup_radius, skill_haste, crit_chance, crit_damage, skill_size | `modifiers/0/stat` |
| #1 cộng thẳng | 6 | +5 = cộng 5 điểm | `modifiers/0/flat` |
| #1 cộng % | 0 | 0.2 = +20%, -0.4 = -40% | `modifiers/0/percent` |
| Lấy ở đâu | khởi đầu: Chiến binh Bắc Âu | *(chỉ xem)* |  |

## Áo choàng gió · `wind_cape`

%% res://data/equipment/wind_cape.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Áo choàng gió |  | `display_name` |
| Ô trang bị | accessory | chọn: weapon, armor, helmet, accessory | `slot` |
| Mô tả | +12% tốc chạy, -15% hồi chiêu |  | `description` |
| Chỉ số #1 | move_speed | Tốc độ chạy · chọn: max_hp, move_speed, attack_power, armor, attack_speed, pickup_radius, skill_haste, crit_chance, crit_damage, skill_size | `modifiers/0/stat` |
| #1 cộng thẳng | 0 | +5 = cộng 5 điểm | `modifiers/0/flat` |
| #1 cộng % | 0.12 | 0.2 = +20%, -0.4 = -40% | `modifiers/0/percent` |
| Chỉ số #2 | skill_haste | Giảm hồi chiêu · chọn: max_hp, move_speed, attack_power, armor, attack_speed, pickup_radius, skill_haste, crit_chance, crit_damage, skill_size | `modifiers/1/stat` |
| #2 cộng thẳng | 0.15 | +5 = cộng 5 điểm | `modifiers/1/flat` |
| #2 cộng % | 0 | 0.2 = +20%, -0.4 = -40% | `modifiers/1/percent` |
| Lấy ở đâu | rơi từ: Kỵ sĩ xương, rơi từ: Chúa tể Tro tàn | *(chỉ xem)* |  |
