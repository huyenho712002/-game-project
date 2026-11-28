---
tags: [thong-so, tu-dong]
---
# Thông số - Kỹ năng

> [!info] Cách chỉnh
> Sửa số ở cột **Giá trị** → lưu → bảo AI **"áp dụng thông số"**. Không sửa cột **Mã**.
> Số thập phân dùng dấu chấm hoặc phẩy đều được (`0.5` = `0,5`). Dòng không có Mã chỉ để xem.
> Note này do công cụ tự sinh từ `data/*.tres` — xem [[00 Cách chỉnh thông số]].

**Sát thương = Sát thương gốc + Sức tấn công × Hệ số công**, rồi nhân phản ứng/chí mạng, trừ giáp.
Thông số hiếm (xuyên, nảy, số đạn...) chỉ hiện khi kỹ năng có dùng — muốn thêm cho kỹ năng khác thì bảo AI.

## Lớp Chiến binh Bắc Âu

### Chém · `basic_slash`

%% res://data/skills/basic_slash.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Chém |  | `display_name` |
| Mô tả | Chém vòng cung trước mặt. |  | `description` |
| Hồi chiêu | 0.4 | giây | `cooldown` |
| Sát thương gốc | 2 | sát thương = gốc + công × hệ số | `base_damage` |
| Hệ số công | 1 | 1 = 100% sức tấn công | `power_ratio` |
| Đẩy lùi | 140 | px/giây | `knockback` |
| Nguyên tố | none | chọn: none, fire, ice, lightning | `element` |
| Theo tốc đánh | có | có = hồi chiêu giảm theo Tốc đánh | `scales_with_attack_speed` |
| Thời gian tồn tại | 0.18 | giây | `lifetime` |
| Khoảng cách ra chiêu | 2 | px tính từ người | `spawn_distance` |
| Dùng bởi | Chiến binh Bắc Âu, Chiến binh, A (Pixel Forge) | *(chỉ xem)* |  |

### Đập đất · `ground_slam`

%% res://data/skills/ground_slam.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Đập đất |  | `display_name` |
| Mô tả | Nện xuống đất, gây sát thương và choáng quái xung quanh. |  | `description` |
| Hồi chiêu | 6 | giây | `cooldown` |
| Sát thương gốc | 10 | sát thương = gốc + công × hệ số | `base_damage` |
| Hệ số công | 1.3 | 1 = 100% sức tấn công | `power_ratio` |
| Đẩy lùi | 220 | px/giây | `knockback` |
| Nguyên tố | none | chọn: none, fire, ice, lightning | `element` |
| Thời gian tồn tại | 0.12 | giây | `lifetime` |
| Bán kính | 46 | px (nổ vùng) | `radius` |
| Khoảng cách ra chiêu | 0 | px tính từ người | `spawn_distance` |
| Gây hiệu ứng | Choáng | *(chỉ xem)* |  |
| Dùng bởi | Chiến binh Bắc Âu, Chiến binh, A (Pixel Forge) | *(chỉ xem)* |  |

### Vòng băng · `frost_nova`

%% res://data/skills/frost_nova.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Vòng băng |  | `display_name` |
| Mô tả | Bùng nổ băng quanh người, đẩy lùi và làm chậm. |  | `description` |
| Hồi chiêu | 7 | giây | `cooldown` |
| Sát thương gốc | 5 | sát thương = gốc + công × hệ số | `base_damage` |
| Hệ số công | 0.8 | 1 = 100% sức tấn công | `power_ratio` |
| Đẩy lùi | 160 | px/giây | `knockback` |
| Nguyên tố | ice | chọn: none, fire, ice, lightning | `element` |
| Thời gian tồn tại | 0.12 | giây | `lifetime` |
| Bán kính | 62 | px (nổ vùng) | `radius` |
| Khoảng cách ra chiêu | 0 | px tính từ người | `spawn_distance` |
| Gây hiệu ứng | Làm chậm | *(chỉ xem)* |  |
| Dùng bởi | Chiến binh Bắc Âu, Pháp sư, Jötunn Băng | *(chỉ xem)* |  |

### Chém lửa · `fire_slash`

%% res://data/skills/fire_slash.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Chém lửa |  | `display_name` |
| Mô tả | Nhát chém rộng bằng lửa, gây bỏng. |  | `description` |
| Hồi chiêu | 4 | giây | `cooldown` |
| Sát thương gốc | 6 | sát thương = gốc + công × hệ số | `base_damage` |
| Hệ số công | 1.5 | 1 = 100% sức tấn công | `power_ratio` |
| Đẩy lùi | 160 | px/giây | `knockback` |
| Nguyên tố | fire | chọn: none, fire, ice, lightning | `element` |
| Thời gian tồn tại | 0.24 | giây | `lifetime` |
| Khoảng cách ra chiêu | 4 | px tính từ người | `spawn_distance` |
| Độ to hiệu ứng | 1.4 | 1 = gốc | `effect_scale` |
| Gây hiệu ứng | Bỏng | *(chỉ xem)* |  |
| Dùng bởi | Chiến binh Bắc Âu, Chiến binh, A (Pixel Forge) | *(chỉ xem)* |  |

## Lớp Chiến binh

### Băng tiễn · `frost_bolt`

%% res://data/skills/frost_bolt.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Băng tiễn |  | `display_name` |
| Mô tả | Bắn mũi băng gây sát thương và làm chậm. |  | `description` |
| Hồi chiêu | 2 | giây | `cooldown` |
| Sát thương gốc | 8 | sát thương = gốc + công × hệ số | `base_damage` |
| Hệ số công | 1.2 | 1 = 100% sức tấn công | `power_ratio` |
| Đẩy lùi | 60 | px/giây | `knockback` |
| Nguyên tố | ice | chọn: none, fire, ice, lightning | `element` |
| Tốc độ bay | 230 | px/giây | `speed` |
| Tầm bay | 280 | px | `max_distance` |
| Khoảng cách ra chiêu | 6 | px tính từ người | `spawn_distance` |
| Gây hiệu ứng | Làm chậm | *(chỉ xem)* |  |
| Dùng bởi | Chiến binh, A (Pixel Forge) | *(chỉ xem)* |  |

## Lớp Pháp sư

### Tia bí thuật · `arcane_bolt`

%% res://data/skills/arcane_bolt.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Tia bí thuật |  | `display_name` |
| Mô tả | Bắn tia phép nhanh. |  | `description` |
| Hồi chiêu | 0.35 | giây | `cooldown` |
| Sát thương gốc | 3 | sát thương = gốc + công × hệ số | `base_damage` |
| Hệ số công | 0.9 | 1 = 100% sức tấn công | `power_ratio` |
| Đẩy lùi | 40 | px/giây | `knockback` |
| Nguyên tố | none | chọn: none, fire, ice, lightning | `element` |
| Theo tốc đánh | có | có = hồi chiêu giảm theo Tốc đánh | `scales_with_attack_speed` |
| Tốc độ bay | 300 | px/giây | `speed` |
| Tầm bay | 260 | px | `max_distance` |
| Khoảng cách ra chiêu | 6 | px tính từ người | `spawn_distance` |
| Dùng bởi | Pháp sư | *(chỉ xem)* |  |

### Cầu lửa · `fireball`

%% res://data/skills/fireball.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Cầu lửa |  | `display_name` |
| Mô tả | Quả cầu lửa nổ tung khi trúng, gây bỏng vùng xung quanh. |  | `description` |
| Hồi chiêu | 3 | giây | `cooldown` |
| Sát thương gốc | 8 | sát thương = gốc + công × hệ số | `base_damage` |
| Hệ số công | 1 | 1 = 100% sức tấn công | `power_ratio` |
| Đẩy lùi | 60 | px/giây | `knockback` |
| Nguyên tố | fire | chọn: none, fire, ice, lightning | `element` |
| Tốc độ bay | 210 | px/giây | `speed` |
| Tầm bay | 300 | px | `max_distance` |
| Khoảng cách ra chiêu | 6 | px tính từ người | `spawn_distance` |
| Kỹ năng nối tiếp | Nổ lửa | *(chỉ xem)* |  |
| Dùng bởi | Pháp sư | *(chỉ xem)* |  |

### Sét chuỗi · `chain_lightning`

%% res://data/skills/chain_lightning.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Sét chuỗi |  | `display_name` |
| Mô tả | Tia sét nhảy qua tối đa 5 kẻ địch, gây nhiễm điện. |  | `description` |
| Hồi chiêu | 4 | giây | `cooldown` |
| Sát thương gốc | 7 | sát thương = gốc + công × hệ số | `base_damage` |
| Hệ số công | 1.1 | 1 = 100% sức tấn công | `power_ratio` |
| Đẩy lùi | 30 | px/giây | `knockback` |
| Nguyên tố | lightning | chọn: none, fire, ice, lightning | `element` |
| Tầm bay | 200 | px | `max_distance` |
| Số lần nảy | 4 | sét chuỗi | `chain_count` |
| Tầm nảy | 110 | px | `chain_range` |
| Gây hiệu ứng | Nhiễm điện | *(chỉ xem)* |  |
| Dùng bởi | Pháp sư | *(chỉ xem)* |  |

## Lớp Thợ săn

### Mũi tên · `arrow`

%% res://data/skills/arrow.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Mũi tên |  | `display_name` |
| Mô tả | Bắn một mũi tên. |  | `description` |
| Hồi chiêu | 0.45 | giây | `cooldown` |
| Sát thương gốc | 3 | sát thương = gốc + công × hệ số | `base_damage` |
| Hệ số công | 1 | 1 = 100% sức tấn công | `power_ratio` |
| Đẩy lùi | 50 | px/giây | `knockback` |
| Nguyên tố | none | chọn: none, fire, ice, lightning | `element` |
| Theo tốc đánh | có | có = hồi chiêu giảm theo Tốc đánh | `scales_with_attack_speed` |
| Tốc độ bay | 340 | px/giây | `speed` |
| Tầm bay | 300 | px | `max_distance` |
| Khoảng cách ra chiêu | 6 | px tính từ người | `spawn_distance` |
| Dùng bởi | Thợ săn | *(chỉ xem)* |  |

### Mưa tên · `multishot`

%% res://data/skills/multishot.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Mưa tên |  | `display_name` |
| Mô tả | Bắn 5 mũi tên hình quạt. |  | `description` |
| Hồi chiêu | 3.5 | giây | `cooldown` |
| Sát thương gốc | 2 | sát thương = gốc + công × hệ số | `base_damage` |
| Hệ số công | 0.8 | 1 = 100% sức tấn công | `power_ratio` |
| Đẩy lùi | 60 | px/giây | `knockback` |
| Nguyên tố | none | chọn: none, fire, ice, lightning | `element` |
| Số đạn | 5 | bắn hình quạt khi > 1 | `projectile_count` |
| Góc toả | 40 | độ | `spread_degrees` |
| Tốc độ bay | 320 | px/giây | `speed` |
| Tầm bay | 260 | px | `max_distance` |
| Khoảng cách ra chiêu | 6 | px tính từ người | `spawn_distance` |
| Dùng bởi | Thợ săn | *(chỉ xem)* |  |

### Tên độc · `poison_arrow`

%% res://data/skills/poison_arrow.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Tên độc |  | `display_name` |
| Mô tả | Mũi tên xuyên 3 kẻ địch, gây độc. |  | `description` |
| Hồi chiêu | 4 | giây | `cooldown` |
| Sát thương gốc | 4 | sát thương = gốc + công × hệ số | `base_damage` |
| Hệ số công | 1 | 1 = 100% sức tấn công | `power_ratio` |
| Đẩy lùi | 30 | px/giây | `knockback` |
| Nguyên tố | none | chọn: none, fire, ice, lightning | `element` |
| Xuyên | 3 | số mục tiêu xuyên qua thêm | `pierce` |
| Tốc độ bay | 300 | px/giây | `speed` |
| Tầm bay | 320 | px | `max_distance` |
| Khoảng cách ra chiêu | 6 | px tính từ người | `spawn_distance` |
| Gây hiệu ứng | Trúng độc | *(chỉ xem)* |  |
| Dùng bởi | Thợ săn | *(chỉ xem)* |  |

### Tên sét · `lightning_arrow`

%% res://data/skills/lightning_arrow.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Tên sét |  | `display_name` |
| Mô tả | Mũi tên sét, khi trúng lan sét sang 3 kẻ địch gần đó. |  | `description` |
| Hồi chiêu | 5 | giây | `cooldown` |
| Sát thương gốc | 6 | sát thương = gốc + công × hệ số | `base_damage` |
| Hệ số công | 1.1 | 1 = 100% sức tấn công | `power_ratio` |
| Đẩy lùi | 40 | px/giây | `knockback` |
| Nguyên tố | lightning | chọn: none, fire, ice, lightning | `element` |
| Tốc độ bay | 330 | px/giây | `speed` |
| Tầm bay | 320 | px | `max_distance` |
| Khoảng cách ra chiêu | 6 | px tính từ người | `spawn_distance` |
| Gây hiệu ứng | Nhiễm điện | *(chỉ xem)* |  |
| Kỹ năng nối tiếp | Tia sét lan | *(chỉ xem)* |  |
| Dùng bởi | Thợ săn | *(chỉ xem)* |  |

## Lớp Samurai

### Trảm · `quick_slash`

%% res://data/skills/quick_slash.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Trảm |  | `display_name` |
| Mô tả | Nhát katana mảnh, cực nhanh. Trúng địch để lại vết cắt. |  | `description` |
| Hồi chiêu | 0.26 | giây | `cooldown` |
| Sát thương gốc | 3 | sát thương = gốc + công × hệ số | `base_damage` |
| Hệ số công | 0.9 | 1 = 100% sức tấn công | `power_ratio` |
| Đẩy lùi | 90 | px/giây | `knockback` |
| Nguyên tố | none | chọn: none, fire, ice, lightning | `element` |
| Theo tốc đánh | có | có = hồi chiêu giảm theo Tốc đánh | `scales_with_attack_speed` |
| Thời gian tồn tại | 0.12 | giây | `lifetime` |
| Khoảng cách ra chiêu | 3 | px tính từ người | `spawn_distance` |
| Độ to hiệu ứng | 1.1 | 1 = gốc | `effect_scale` |
| Dùng bởi | Samurai | *(chỉ xem)* |  |

### Kiếm khí · `sword_wave`

%% res://data/skills/sword_wave.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Kiếm khí |  | `display_name` |
| Mô tả | Chém mạnh ra trước, phóng lưỡi kiếm khí xuyên qua mọi kẻ địch. Nâng cấp: dài và to hơn. |  | `description` |
| Hồi chiêu | 3 | giây | `cooldown` |
| Sát thương gốc | 14 | sát thương = gốc + công × hệ số | `base_damage` |
| Hệ số công | 1.6 | 1 = 100% sức tấn công | `power_ratio` |
| Đẩy lùi | 160 | px/giây | `knockback` |
| Nguyên tố | none | chọn: none, fire, ice, lightning | `element` |
| Xuyên | 99 | số mục tiêu xuyên qua thêm | `pierce` |
| Tốc độ bay | 380 | px/giây | `speed` |
| Tầm bay | 190 | px | `max_distance` |
| Khoảng cách ra chiêu | 10 | px tính từ người | `spawn_distance` |
| Dùng bởi | Samurai | *(chỉ xem)* |  |

### Thiểm ảnh trảm · `shadow_dash`

%% res://data/skills/shadow_dash.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Thiểm ảnh trảm |  | `display_name` |
| Mô tả | Lướt vụt qua kẻ địch, để lại đường cắt. Một nhịp sau đường cắt loé sáng, gây sát thương lớn. |  | `description` |
| Hồi chiêu | 8 | giây | `cooldown` |
| Sát thương gốc | 30 | sát thương = gốc + công × hệ số | `base_damage` |
| Hệ số công | 2.4 | 1 = 100% sức tấn công | `power_ratio` |
| Đẩy lùi | 60 | px/giây | `knockback` |
| Nguyên tố | none | chọn: none, fire, ice, lightning | `element` |
| Tốc độ bay | 950 | px/giây | `speed` |
| Tầm bay | 150 | px | `max_distance` |
| Thời gian tồn tại | 0.1 | giây | `lifetime` |
| Bán kính | 14 | px (nổ vùng) | `radius` |
| Báo trước | 0.22 | giây hiện vòng cảnh báo trước khi nổ | `telegraph_time` |
| Dùng bởi | Samurai | *(chỉ xem)* |  |

### Thần võ · `divine_form`

%% res://data/skills/divine_form.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Thần võ |  | `display_name` |
| Mô tả | Biến hình: hào quang thần thánh bao quanh, mọi đòn và kỹ năng mạnh hơn, nhanh hơn, to hơn. |  | `description` |
| Hồi chiêu | 30 | giây | `cooldown` |
| Sát thương gốc | 0 | sát thương = gốc + công × hệ số | `base_damage` |
| Hệ số công | 1 | 1 = 100% sức tấn công | `power_ratio` |
| Đẩy lùi | 0 | px/giây | `knockback` |
| Nguyên tố | none | chọn: none, fire, ice, lightning | `element` |
| Gây hiệu ứng | Thần võ | *(chỉ xem)* |  |
| Dùng bởi | Samurai | *(chỉ xem)* |  |

## Lớp A (Pixel Forge)

## Kỹ năng quái và boss

### Chém rỉ sét · `draugr_cleave`

%% res://data/skills/draugr_cleave.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Chém rỉ sét |  | `display_name` |
| Mô tả | Draugr vung kiếm rỉ chém ngang sau khi nhấp nháy báo trước. |  | `description` |
| Hồi chiêu | 1.8 | giây | `cooldown` |
| Sát thương gốc | 10 | sát thương = gốc + công × hệ số | `base_damage` |
| Hệ số công | 0 | 1 = 100% sức tấn công | `power_ratio` |
| Đẩy lùi | 170 | px/giây | `knockback` |
| Nguyên tố | none | chọn: none, fire, ice, lightning | `element` |
| Thời gian tồn tại | 0.18 | giây | `lifetime` |
| Khoảng cách ra chiêu | 2 | px tính từ người | `spawn_distance` |
| Dùng bởi | Draugr | *(chỉ xem)* |  |

### Tên xương · `bone_arrow`

%% res://data/skills/bone_arrow.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Tên xương |  | `display_name` |
| Mô tả | Cung thủ xương bắn tên. |  | `description` |
| Hồi chiêu | 2.4 | giây | `cooldown` |
| Sát thương gốc | 8 | sát thương = gốc + công × hệ số | `base_damage` |
| Hệ số công | 0 | 1 = 100% sức tấn công | `power_ratio` |
| Đẩy lùi | 60 | px/giây | `knockback` |
| Nguyên tố | none | chọn: none, fire, ice, lightning | `element` |
| Tốc độ bay | 170 | px/giây | `speed` |
| Tầm bay | 320 | px | `max_distance` |
| Khoảng cách ra chiêu | 6 | px tính từ người | `spawn_distance` |
| Dùng bởi | Cung thủ xương | *(chỉ xem)* |  |

### Nện tro · `ash_slam`

%% res://data/skills/ash_slam.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Nện tro |  | `display_name` |
| Mô tả | Boss nện xuống vị trí người chơi sau khi báo trước. |  | `description` |
| Hồi chiêu | 3 | giây | `cooldown` |
| Sát thương gốc | 18 | sát thương = gốc + công × hệ số | `base_damage` |
| Hệ số công | 0 | 1 = 100% sức tấn công | `power_ratio` |
| Đẩy lùi | 200 | px/giây | `knockback` |
| Nguyên tố | fire | chọn: none, fire, ice, lightning | `element` |
| Tầm bay | 420 | px | `max_distance` |
| Thời gian tồn tại | 0.12 | giây | `lifetime` |
| Bán kính | 46 | px (nổ vùng) | `radius` |
| Báo trước | 0.9 | giây hiện vòng cảnh báo trước khi nổ | `telegraph_time` |
| Nổ tại mục tiêu | có | có = nổ ở chỗ chuột/quái thay vì quanh người | `at_target` |
| Gây hiệu ứng | Bỏng | *(chỉ xem)* |  |
| Dùng bởi | Chúa tể Tro tàn | *(chỉ xem)* |  |

### Loạt cầu lửa · `ash_volley`

%% res://data/skills/ash_volley.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Loạt cầu lửa |  | `display_name` |
| Mô tả | Boss bắn 3 cầu lửa về phía người chơi. |  | `description` |
| Hồi chiêu | 2.5 | giây | `cooldown` |
| Sát thương gốc | 12 | sát thương = gốc + công × hệ số | `base_damage` |
| Hệ số công | 0 | 1 = 100% sức tấn công | `power_ratio` |
| Đẩy lùi | 80 | px/giây | `knockback` |
| Nguyên tố | fire | chọn: none, fire, ice, lightning | `element` |
| Số đạn | 3 | bắn hình quạt khi > 1 | `projectile_count` |
| Góc toả | 30 | độ | `spread_degrees` |
| Tốc độ bay | 190 | px/giây | `speed` |
| Tầm bay | 440 | px | `max_distance` |
| Dùng bởi | Chúa tể Tro tàn | *(chỉ xem)* |  |

### Vòng tro · `ash_ring`

%% res://data/skills/ash_ring.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Vòng tro |  | `display_name` |
| Mô tả | Boss bắn 12 viên lửa toả tròn. |  | `description` |
| Hồi chiêu | 3.5 | giây | `cooldown` |
| Sát thương gốc | 9 | sát thương = gốc + công × hệ số | `base_damage` |
| Hệ số công | 0 | 1 = 100% sức tấn công | `power_ratio` |
| Đẩy lùi | 60 | px/giây | `knockback` |
| Nguyên tố | fire | chọn: none, fire, ice, lightning | `element` |
| Số đạn | 12 | bắn hình quạt khi > 1 | `projectile_count` |
| Góc toả | 360 | độ | `spread_degrees` |
| Tốc độ bay | 130 | px/giây | `speed` |
| Tầm bay | 420 | px | `max_distance` |
| Khoảng cách ra chiêu | 10 | px tính từ người | `spawn_distance` |
| Dùng bởi | Chúa tể Tro tàn | *(chỉ xem)* |  |

### Nện băng · `frost_slam`

%% res://data/skills/frost_slam.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Nện băng |  | `display_name` |
| Mô tả | Jötunn nện gậy băng xuống chỗ người chơi sau khi báo trước, làm chậm. |  | `description` |
| Hồi chiêu | 3 | giây | `cooldown` |
| Sát thương gốc | 16 | sát thương = gốc + công × hệ số | `base_damage` |
| Hệ số công | 0 | 1 = 100% sức tấn công | `power_ratio` |
| Đẩy lùi | 190 | px/giây | `knockback` |
| Nguyên tố | ice | chọn: none, fire, ice, lightning | `element` |
| Tầm bay | 640 | px | `max_distance` |
| Thời gian tồn tại | 0.12 | giây | `lifetime` |
| Bán kính | 44 | px (nổ vùng) | `radius` |
| Báo trước | 0.9 | giây hiện vòng cảnh báo trước khi nổ | `telegraph_time` |
| Nổ tại mục tiêu | có | có = nổ ở chỗ chuột/quái thay vì quanh người | `at_target` |
| Gây hiệu ứng | Làm chậm | *(chỉ xem)* |  |
| Dùng bởi | Jötunn Băng | *(chỉ xem)* |  |

### Vòng mảnh băng · `ice_shard_ring`

%% res://data/skills/ice_shard_ring.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Vòng mảnh băng |  | `display_name` |
| Mô tả | Jötunn bắn mảnh băng toả tròn. |  | `description` |
| Hồi chiêu | 3.5 | giây | `cooldown` |
| Sát thương gốc | 8 | sát thương = gốc + công × hệ số | `base_damage` |
| Hệ số công | 0 | 1 = 100% sức tấn công | `power_ratio` |
| Đẩy lùi | 50 | px/giây | `knockback` |
| Nguyên tố | ice | chọn: none, fire, ice, lightning | `element` |
| Số đạn | 10 | bắn hình quạt khi > 1 | `projectile_count` |
| Góc toả | 360 | độ | `spread_degrees` |
| Tốc độ bay | 170 | px/giây | `speed` |
| Tầm bay | 640 | px | `max_distance` |
| Khoảng cách ra chiêu | 10 | px tính từ người | `spawn_distance` |
| Gây hiệu ứng | Làm chậm | *(chỉ xem)* |  |
| Dùng bởi | Jötunn Băng | *(chỉ xem)* |  |

## Khác (kỹ năng nối tiếp, thùng nổ...)

### Thùng nổ · `barrel_blast`

%% res://data/skills/barrel_blast.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Thùng nổ |  | `display_name` |
| Mô tả | Vụ nổ khi thùng thuốc nổ vỡ. |  | `description` |
| Hồi chiêu | 0.5 | giây | `cooldown` |
| Sát thương gốc | 28 | sát thương = gốc + công × hệ số | `base_damage` |
| Hệ số công | 0 | 1 = 100% sức tấn công | `power_ratio` |
| Đẩy lùi | 220 | px/giây | `knockback` |
| Nguyên tố | fire | chọn: none, fire, ice, lightning | `element` |
| Thời gian tồn tại | 0.12 | giây | `lifetime` |
| Bán kính | 56 | px (nổ vùng) | `radius` |
| Khoảng cách ra chiêu | 0 | px tính từ người | `spawn_distance` |
| Gây hiệu ứng | Bỏng | *(chỉ xem)* |  |
| Dùng bởi | (chỉ nối tiếp / vật thể) | *(chỉ xem)* |  |

### Nổ lửa · `fireball_blast`

%% res://data/skills/fireball_blast.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Nổ lửa |  | `display_name` |
| Mô tả | Vụ nổ của cầu lửa. |  | `description` |
| Hồi chiêu | 0.5 | giây | `cooldown` |
| Sát thương gốc | 6 | sát thương = gốc + công × hệ số | `base_damage` |
| Hệ số công | 1 | 1 = 100% sức tấn công | `power_ratio` |
| Đẩy lùi | 120 | px/giây | `knockback` |
| Nguyên tố | fire | chọn: none, fire, ice, lightning | `element` |
| Thời gian tồn tại | 0.1 | giây | `lifetime` |
| Bán kính | 36 | px (nổ vùng) | `radius` |
| Khoảng cách ra chiêu | 0 | px tính từ người | `spawn_distance` |
| Gây hiệu ứng | Bỏng | *(chỉ xem)* |  |
| Dùng bởi | (chỉ nối tiếp / vật thể) | *(chỉ xem)* |  |

### Tia sét lan · `lightning_spark`

%% res://data/skills/lightning_spark.tres %%
| Thông số | Giá trị | Giải thích | Mã |
|---|---:|---|---|
| Tên hiển thị | Tia sét lan |  | `display_name` |
| Mô tả | Sét lan ra từ mũi tên sét. |  | `description` |
| Hồi chiêu | 0.5 | giây | `cooldown` |
| Sát thương gốc | 4 | sát thương = gốc + công × hệ số | `base_damage` |
| Hệ số công | 0.6 | 1 = 100% sức tấn công | `power_ratio` |
| Đẩy lùi | 0 | px/giây | `knockback` |
| Nguyên tố | lightning | chọn: none, fire, ice, lightning | `element` |
| Tầm bay | 60 | px | `max_distance` |
| Số lần nảy | 3 | sét chuỗi | `chain_count` |
| Tầm nảy | 100 | px | `chain_range` |
| Gây hiệu ứng | Nhiễm điện | *(chỉ xem)* |  |
| Dùng bởi | (chỉ nối tiếp / vật thể) | *(chỉ xem)* |  |
