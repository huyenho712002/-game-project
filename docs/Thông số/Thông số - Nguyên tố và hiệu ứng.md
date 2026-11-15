---
tags: [thong-so, tu-dong]
---
# Thông số - Nguyên tố và hiệu ứng

> [!info] Cách chỉnh
> Sửa số ở cột **Giá trị** → lưu → bảo AI **"áp dụng thông số"**. Không sửa cột **Mã**.
> Số thập phân dùng dấu chấm hoặc phẩy đều được (`0.5` = `0,5`). Dòng không có Mã chỉ để xem.
> Note này do công cụ tự sinh từ `data/*.tres` — xem [[00 Cách chỉnh thông số]].

Đòn có nguyên tố trúng mục tiêu **đang bị** hiệu ứng → phản ứng.

## Phản ứng nguyên tố

### TAN CHẢY · `melt`

%% res://data/combat/reactions.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiện trên màn hình | TAN CHẢY |  | `reactions/0/display_name` |
| Đòn nguyên tố | fire | chọn: none, fire, ice, lightning | `reactions/0/trigger_element` |
| Mục tiêu đang bị | slow | id hiệu ứng: slow, burn, shock, freeze, poison... | `reactions/0/required_status` |
| Nhân sát thương | 2 | 2 = gấp đôi | `reactions/0/damage_multiplier` |
| Xoá hiệu ứng cũ | có |  | `reactions/0/consume_status` |

### QUÁ TẢI · `overload`

%% res://data/combat/reactions.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiện trên màn hình | QUÁ TẢI |  | `reactions/1/display_name` |
| Đòn nguyên tố | lightning | chọn: none, fire, ice, lightning | `reactions/1/trigger_element` |
| Mục tiêu đang bị | burn | id hiệu ứng: slow, burn, shock, freeze, poison... | `reactions/1/required_status` |
| Nhân sát thương | 1.6 | 2 = gấp đôi | `reactions/1/damage_multiplier` |
| Xoá hiệu ứng cũ | có |  | `reactions/1/consume_status` |
| Gây thêm hiệu ứng | Choáng | *(chỉ xem)* |  |

### ĐÓNG BĂNG · `freeze`

%% res://data/combat/reactions.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiện trên màn hình | ĐÓNG BĂNG |  | `reactions/2/display_name` |
| Đòn nguyên tố | ice | chọn: none, fire, ice, lightning | `reactions/2/trigger_element` |
| Mục tiêu đang bị | shock | id hiệu ứng: slow, burn, shock, freeze, poison... | `reactions/2/required_status` |
| Nhân sát thương | 1.3 | 2 = gấp đôi | `reactions/2/damage_multiplier` |
| Xoá hiệu ứng cũ | có |  | `reactions/2/consume_status` |
| Gây thêm hiệu ứng | Đóng băng | *(chỉ xem)* |  |

### VỠ VỤN · `shatter`

%% res://data/combat/reactions.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiện trên màn hình | VỠ VỤN |  | `reactions/3/display_name` |
| Đòn nguyên tố | none | chọn: none, fire, ice, lightning | `reactions/3/trigger_element` |
| Mục tiêu đang bị | freeze | id hiệu ứng: slow, burn, shock, freeze, poison... | `reactions/3/required_status` |
| Nhân sát thương | 2.5 | 2 = gấp đôi | `reactions/3/damage_multiplier` |
| Xoá hiệu ứng cũ | có |  | `reactions/3/consume_status` |

### BÙNG ĐỘC · `toxic_fire`

%% res://data/combat/reactions.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiện trên màn hình | BÙNG ĐỘC |  | `reactions/4/display_name` |
| Đòn nguyên tố | fire | chọn: none, fire, ice, lightning | `reactions/4/trigger_element` |
| Mục tiêu đang bị | poison | id hiệu ứng: slow, burn, shock, freeze, poison... | `reactions/4/required_status` |
| Nhân sát thương | 1.6 | 2 = gấp đôi | `reactions/4/damage_multiplier` |
| Xoá hiệu ứng cũ | có |  | `reactions/4/consume_status` |

## Hiệu ứng trạng thái

### Bỏng · `burn`

%% res://data/status/burn.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Bỏng |  | `display_name` |
| Thời gian | 3 | giây | `duration` |
| Nhịp gây sát thương | 0.5 | giây (0 = không gây) | `tick_interval` |
| Sát thương mỗi nhịp | 3 |  | `damage_per_tick` |
| Làm choáng | không | có/không | `stuns` |

### Thần võ · `divine_form`

%% res://data/status/divine_form.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Thần võ |  | `display_name` |
| Thời gian | 10 | giây | `duration` |
| Nhịp gây sát thương | 0 | giây (0 = không gây) | `tick_interval` |
| Sát thương mỗi nhịp | 0 |  | `damage_per_tick` |
| Làm choáng | không | có/không | `stuns` |
| Chỉ số #1 | attack_power | Sức tấn công · chọn: max_hp, move_speed, attack_power, armor, attack_speed, pickup_radius, skill_haste, crit_chance, crit_damage, skill_size | `modifiers/0/stat` |
| #1 cộng thẳng | 0 | +5 = cộng 5 điểm | `modifiers/0/flat` |
| #1 cộng % | 0.5 | 0.2 = +20%, -0.4 = -40% | `modifiers/0/percent` |
| Chỉ số #2 | attack_speed | Tốc đánh · chọn: max_hp, move_speed, attack_power, armor, attack_speed, pickup_radius, skill_haste, crit_chance, crit_damage, skill_size | `modifiers/1/stat` |
| #2 cộng thẳng | 0 | +5 = cộng 5 điểm | `modifiers/1/flat` |
| #2 cộng % | 0.4 | 0.2 = +20%, -0.4 = -40% | `modifiers/1/percent` |
| Chỉ số #3 | crit_chance | Tỉ lệ chí mạng · chọn: max_hp, move_speed, attack_power, armor, attack_speed, pickup_radius, skill_haste, crit_chance, crit_damage, skill_size | `modifiers/2/stat` |
| #3 cộng thẳng | 0.2 | +5 = cộng 5 điểm | `modifiers/2/flat` |
| #3 cộng % | 0 | 0.2 = +20%, -0.4 = -40% | `modifiers/2/percent` |
| Chỉ số #4 | move_speed | Tốc độ chạy · chọn: max_hp, move_speed, attack_power, armor, attack_speed, pickup_radius, skill_haste, crit_chance, crit_damage, skill_size | `modifiers/3/stat` |
| #4 cộng thẳng | 0 | +5 = cộng 5 điểm | `modifiers/3/flat` |
| #4 cộng % | 0.2 | 0.2 = +20%, -0.4 = -40% | `modifiers/3/percent` |
| Chỉ số #5 | skill_size | Cỡ kỹ năng · chọn: max_hp, move_speed, attack_power, armor, attack_speed, pickup_radius, skill_haste, crit_chance, crit_damage, skill_size | `modifiers/4/stat` |
| #5 cộng thẳng | 0.4 | +5 = cộng 5 điểm | `modifiers/4/flat` |
| #5 cộng % | 0 | 0.2 = +20%, -0.4 = -40% | `modifiers/4/percent` |

### Đóng băng · `freeze`

%% res://data/status/freeze.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Đóng băng |  | `display_name` |
| Thời gian | 1.4 | giây | `duration` |
| Nhịp gây sát thương | 0 | giây (0 = không gây) | `tick_interval` |
| Sát thương mỗi nhịp | 0 |  | `damage_per_tick` |
| Làm choáng | có | có/không | `stuns` |

### Trúng độc · `poison`

%% res://data/status/poison.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Trúng độc |  | `display_name` |
| Thời gian | 3 | giây | `duration` |
| Nhịp gây sát thương | 0.5 | giây (0 = không gây) | `tick_interval` |
| Sát thương mỗi nhịp | 2 |  | `damage_per_tick` |
| Làm choáng | không | có/không | `stuns` |

### Nhiễm điện · `shock`

%% res://data/status/shock.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Nhiễm điện |  | `display_name` |
| Thời gian | 2.5 | giây | `duration` |
| Nhịp gây sát thương | 0 | giây (0 = không gây) | `tick_interval` |
| Sát thương mỗi nhịp | 0 |  | `damage_per_tick` |
| Làm choáng | không | có/không | `stuns` |
| Chỉ số #1 | armor | Giáp · chọn: max_hp, move_speed, attack_power, armor, attack_speed, pickup_radius, skill_haste, crit_chance, crit_damage, skill_size | `modifiers/0/stat` |
| #1 cộng thẳng | -2 | +5 = cộng 5 điểm | `modifiers/0/flat` |
| #1 cộng % | 0 | 0.2 = +20%, -0.4 = -40% | `modifiers/0/percent` |

### Làm chậm · `slow`

%% res://data/status/slow.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Làm chậm |  | `display_name` |
| Thời gian | 2 | giây | `duration` |
| Nhịp gây sát thương | 0 | giây (0 = không gây) | `tick_interval` |
| Sát thương mỗi nhịp | 0 |  | `damage_per_tick` |
| Làm choáng | không | có/không | `stuns` |
| Chỉ số #1 | move_speed | Tốc độ chạy · chọn: max_hp, move_speed, attack_power, armor, attack_speed, pickup_radius, skill_haste, crit_chance, crit_damage, skill_size | `modifiers/0/stat` |
| #1 cộng thẳng | 0 | +5 = cộng 5 điểm | `modifiers/0/flat` |
| #1 cộng % | -0.45 | 0.2 = +20%, -0.4 = -40% | `modifiers/0/percent` |

### Choáng · `stun`

%% res://data/status/stun.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Choáng |  | `display_name` |
| Thời gian | 0.6 | giây | `duration` |
| Nhịp gây sát thương | 0 | giây (0 = không gây) | `tick_interval` |
| Sát thương mỗi nhịp | 0 |  | `damage_per_tick` |
| Làm choáng | có | có/không | `stuns` |
