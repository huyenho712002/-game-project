---
tags: [thong-so, tu-dong]
---
# Thông số - Lên cấp và nâng cấp

> [!info] Cách chỉnh
> Sửa số ở cột **Giá trị** → lưu → bảo AI **"áp dụng thông số"**. Không sửa cột **Mã**.
> Số thập phân dùng dấu chấm hoặc phẩy đều được (`0.5` = `0,5`). Dòng không có Mã chỉ để xem.
> Note này do công cụ tự sinh từ `data/*.tres` — xem [[00 Cách chỉnh thông số]].

## Lên cấp

%% res://data/progression/default_progression.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| EXP lên cấp 2 | 4 |  | `base_exp` |
| Hệ số tăng EXP | 1.35 | mỗi cấp cần gấp bấy nhiêu lần cấp trước | `exp_growth` |
| Số thẻ nâng cấp mỗi lần | 3 |  | `choices_per_level` |

EXP cần theo cấp (tính từ 2 số trên, chỉ xem):

| Lên cấp | EXP cần |
|---|---:|
| 1 → 2 | 4 |
| 2 → 3 | 5 |
| 3 → 4 | 7 |
| 4 → 5 | 10 |
| 5 → 6 | 13 |
| 6 → 7 | 18 |
| 7 → 8 | 24 |
| 8 → 9 | 33 |
| 9 → 10 | 44 |
| 10 → 11 | 60 |

## Thẻ nâng cấp

### Phước lành đầm lầy · `blessing_fury`

%% res://data/upgrades/blessing_fury.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Phước lành đầm lầy |  | `display_name` |
| Mô tả | +25% sức tấn công, +10% tốc chạy (chỉ trong trận) |  | `description` |
| Chỉ số #1 | attack_power | Sức tấn công · chọn: max_hp, move_speed, attack_power, armor, attack_speed, pickup_radius, skill_haste, crit_chance, crit_damage, skill_size | `modifiers/0/stat` |
| #1 cộng thẳng | 0 | +5 = cộng 5 điểm | `modifiers/0/flat` |
| #1 cộng % | 0.25 | 0.2 = +20%, -0.4 = -40% | `modifiers/0/percent` |
| Chỉ số #2 | move_speed | Tốc độ chạy · chọn: max_hp, move_speed, attack_power, armor, attack_speed, pickup_radius, skill_haste, crit_chance, crit_damage, skill_size | `modifiers/1/stat` |
| #2 cộng thẳng | 0 | +5 = cộng 5 điểm | `modifiers/1/flat` |
| #2 cộng % | 0.1 | 0.2 = +20%, -0.4 = -40% | `modifiers/1/percent` |
| Có trong bể lên cấp | không (phần thưởng NPC...) | *(chỉ xem)* |  |

### Cuồng nộ · `frenzy`

%% res://data/upgrades/frenzy.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Cuồng nộ |  | `display_name` |
| Mô tả | +20% tốc đánh |  | `description` |
| Chỉ số #1 | attack_speed | Tốc đánh · chọn: max_hp, move_speed, attack_power, armor, attack_speed, pickup_radius, skill_haste, crit_chance, crit_damage, skill_size | `modifiers/0/stat` |
| #1 cộng thẳng | 0 | +5 = cộng 5 điểm | `modifiers/0/flat` |
| #1 cộng % | 0.2 | 0.2 = +20%, -0.4 = -40% | `modifiers/0/percent` |
| Có trong bể lên cấp | có | *(chỉ xem)* |  |

### Thần tốc · `haste`

%% res://data/upgrades/haste.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Thần tốc |  | `display_name` |
| Mô tả | -15% hồi chiêu kỹ năng |  | `description` |
| Chỉ số #1 | skill_haste | Giảm hồi chiêu · chọn: max_hp, move_speed, attack_power, armor, attack_speed, pickup_radius, skill_haste, crit_chance, crit_damage, skill_size | `modifiers/0/stat` |
| #1 cộng thẳng | 0.15 | +5 = cộng 5 điểm | `modifiers/0/flat` |
| #1 cộng % | 0 | 0.2 = +20%, -0.4 = -40% | `modifiers/0/percent` |
| Có trong bể lên cấp | có | *(chỉ xem)* |  |

### Da sắt · `iron_skin`

%% res://data/upgrades/iron_skin.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Da sắt |  | `display_name` |
| Mô tả | +2 giáp |  | `description` |
| Chỉ số #1 | armor | Giáp · chọn: max_hp, move_speed, attack_power, armor, attack_speed, pickup_radius, skill_haste, crit_chance, crit_damage, skill_size | `modifiers/0/stat` |
| #1 cộng thẳng | 2 | +5 = cộng 5 điểm | `modifiers/0/flat` |
| #1 cộng % | 0 | 0.2 = +20%, -0.4 = -40% | `modifiers/0/percent` |
| Có trong bể lên cấp | có | *(chỉ xem)* |  |

### Mắt ưng · `keen_eye`

%% res://data/upgrades/keen_eye.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Mắt ưng |  | `display_name` |
| Mô tả | +8% tỉ lệ chí mạng |  | `description` |
| Chỉ số #1 | crit_chance | Tỉ lệ chí mạng · chọn: max_hp, move_speed, attack_power, armor, attack_speed, pickup_radius, skill_haste, crit_chance, crit_damage, skill_size | `modifiers/0/stat` |
| #1 cộng thẳng | 0.08 | +5 = cộng 5 điểm | `modifiers/0/flat` |
| #1 cộng % | 0 | 0.2 = +20%, -0.4 = -40% | `modifiers/0/percent` |
| Có trong bể lên cấp | có | *(chỉ xem)* |  |

### Nam châm · `magnet`

%% res://data/upgrades/magnet.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Nam châm |  | `display_name` |
| Mô tả | +40% tầm hút vật phẩm |  | `description` |
| Chỉ số #1 | pickup_radius | Tầm hút đồ · chọn: max_hp, move_speed, attack_power, armor, attack_speed, pickup_radius, skill_haste, crit_chance, crit_damage, skill_size | `modifiers/0/stat` |
| #1 cộng thẳng | 0 | +5 = cộng 5 điểm | `modifiers/0/flat` |
| #1 cộng % | 0.4 | 0.2 = +20%, -0.4 = -40% | `modifiers/0/percent` |
| Có trong bể lên cấp | có | *(chỉ xem)* |  |

### Sức mạnh · `might`

%% res://data/upgrades/might.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Sức mạnh |  | `display_name` |
| Mô tả | +20% sức tấn công |  | `description` |
| Chỉ số #1 | attack_power | Sức tấn công · chọn: max_hp, move_speed, attack_power, armor, attack_speed, pickup_radius, skill_haste, crit_chance, crit_damage, skill_size | `modifiers/0/stat` |
| #1 cộng thẳng | 0 | +5 = cộng 5 điểm | `modifiers/0/flat` |
| #1 cộng % | 0.2 | 0.2 = +20%, -0.4 = -40% | `modifiers/0/percent` |
| Có trong bể lên cấp | có | *(chỉ xem)* |  |

### Nhanh nhẹn · `swiftness`

%% res://data/upgrades/swiftness.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Nhanh nhẹn |  | `display_name` |
| Mô tả | +12% tốc độ chạy |  | `description` |
| Chỉ số #1 | move_speed | Tốc độ chạy · chọn: max_hp, move_speed, attack_power, armor, attack_speed, pickup_radius, skill_haste, crit_chance, crit_damage, skill_size | `modifiers/0/stat` |
| #1 cộng thẳng | 0 | +5 = cộng 5 điểm | `modifiers/0/flat` |
| #1 cộng % | 0.12 | 0.2 = +20%, -0.4 = -40% | `modifiers/0/percent` |
| Có trong bể lên cấp | có | *(chỉ xem)* |  |

### Kiếm khí tinh luyện · `sword_wave_mastery`

%% res://data/upgrades/sword_wave_mastery.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Kiếm khí tinh luyện |  | `display_name` |
| Mô tả | Kiếm khí dài và to hơn 25%, +15% sát thương (tối đa 5 lần) |  | `description` |
| Nâng cấp kỹ năng | Kiếm khí | *(chỉ xem)* |  |
| Kỹ năng: + sát thương | 0.15 | 0.15 = +15% mỗi lần chọn | `skill_bonus/damage_percent` |
| Kỹ năng: + kích thước | 0.25 | 0.25 = to hơn 25% mỗi lần chọn | `skill_bonus/size_percent` |
| Kỹ năng: + tầm bay/lướt | 0.25 | 0.25 = xa hơn 25% mỗi lần chọn | `skill_bonus/reach_percent` |
| Chọn tối đa | 5 | số lần trong 1 trận (0 = không giới hạn) | `max_stacks` |
| Có trong bể lên cấp | có | *(chỉ xem)* |  |

### Sinh lực · `vitality`

%% res://data/upgrades/vitality.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Sinh lực |  | `display_name` |
| Mô tả | +25 máu tối đa |  | `description` |
| Chỉ số #1 | max_hp | Máu tối đa · chọn: max_hp, move_speed, attack_power, armor, attack_speed, pickup_radius, skill_haste, crit_chance, crit_damage, skill_size | `modifiers/0/stat` |
| #1 cộng thẳng | 25 | +5 = cộng 5 điểm | `modifiers/0/flat` |
| #1 cộng % | 0 | 0.2 = +20%, -0.4 = -40% | `modifiers/0/percent` |
| Có trong bể lên cấp | có | *(chỉ xem)* |  |
