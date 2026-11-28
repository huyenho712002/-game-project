---
tags: [he-thong]
trang-thai: chay
thu-muc: systems/pickup/
---
# Pickup System
*Vật phẩm rơi trên sàn: ngọc EXP, bình máu, rương trang bị*

## File
| File | Nhiệm vụ |
|---|---|
| `pickup_data.gd` | `PickupData` — hình ảnh, giá trị ngọc lớn, tốc độ hút |
| `pickup.gd` | `Pickup` — 1 vật phẩm: văng ra, nhấp nhô, bay về người chơi, được nhặt |
| `pickup_spawner.gd` | `PickupSpawner` — node trong Game, sinh vật phẩm theo EventBus |

Dữ liệu: `data/pickups/pickups.tres`.

> Trang bị rơi hiện **icon của món đồ** (`EquipmentData.icon`), chưa có icon thì hiện rương. Nhặt trang bị → phát `item_collected(item)`.

## Luồng
`enemy_died` → rơi ngọc EXP (chia ngọc lớn `big_exp_value` + ngọc nhỏ 1 EXP) → người chơi vào tầm `pickup_radius` → ngọc bay về → `exp_collected` → [[Progression System]] cộng EXP.
Hết 1 đợt (`wave_cleared`) → mọi vật phẩm còn lại tự bay về.

| Loại | Khi nhặt |
|---|---|
| EXP | `EventBus.exp_collected(amount)` |
| Máu | `HealthComponent.heal(amount)` của Player |
| Trang bị | `EquipmentComponent.equip(item)` của Player |

## API công khai
`PickupSpawner.spawn_item(item, pos)` · `Pickup.attract()`

## Tín hiệu EventBus
Nghe: `enemy_died`, `heal_dropped`, `equipment_dropped`, `wave_cleared` · Phát: `exp_collected`, `pickup_collected`
