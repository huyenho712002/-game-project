---
tags: [he-thong]
trang-thai: chay
thu-muc: systems/character/
---
# Character System
*Nhân vật, thuộc tính, (trang bị ở [[Equipment System]])*

## File
| File | Nhiệm vụ |
|---|---|
| `character_stats.gd` | `CharacterStats` — chỉ số gốc (Resource) |
| `stat_modifier.gd` | `StatModifier` — 1 thay đổi chỉ số (flat / percent) |
| `stats_component.gd` | `StatsComponent` — gốc + modifier theo nguồn |
| `health_component.gd` | `HealthComponent` — máu, chết |
| `character_data.gd` | `CharacterData` — dữ liệu class người chơi |
| `player/player.gd/.tscn` | `Player` — đọc input, di chuyển, gọi kỹ năng |

## API công khai
- `StatsComponent.setup(base)`, `get_stat(StatIds.X)`, `add_modifiers(source, mods)`, `set_modifiers(source, mods)`, `remove_source(source)`; signal `stat_changed(stat, value)`
- `HealthComponent.take_damage(amount)`, `heal(amount)`, `current`, `maximum`, `is_dead`; signals `health_changed`, `damaged`, `died`
- `Player.set_camera_limits(rect)`, `facing`

## Nguồn modifier
| Nguồn | Ai đặt |
|---|---|
| `equip:<slot>` | EquipmentComponent |
| `status:<id>` | StatusComponent |
| `upgrades` | ProgressionSystem |

## Chỉ số
`max_hp`, `move_speed`, `attack_power`, `armor`, `attack_speed`

## Tín hiệu EventBus
Phát: `player_spawned`, `player_health_changed`, `player_died`

## Việc tiếp theo
- [ ] Lướt né (dash) có i-frame
- [ ] Nhiều class (thêm `data/characters/*.tres`)
