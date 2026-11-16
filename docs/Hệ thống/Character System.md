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
| `character_data.gd` | `CharacterData` — dữ liệu class người chơi (gồm hình: `sprite_frames`, `sprite_offset`, `sprite_scale`) |
| `dash_component.gd` | `DashComponent` — lướt né + bất tử (thông số trong `CharacterData` nhóm Dash) |
| `player/player.gd/.tscn` | `Player` — đọc input, di chuyển, lướt, gọi kỹ năng, tự ngắm khi dùng bàn phím |

## API công khai
- `StatsComponent.setup(base)`, `get_stat(StatIds.X)`, `add_modifiers(source, mods)`, `set_modifiers(source, mods)`, `remove_source(source)`; signal `stat_changed(stat, value)`
- `HealthComponent.take_damage(amount)`, `heal(amount)`, `current`, `maximum`, `is_dead`; signals `health_changed`, `damaged`, `died`
- `Player.set_camera_limits(rect)`, `facing`, `stats`, `health`, `equipment`, `caster`, `dash`
- `DashComponent.try_dash(dir)`, `force_dash(dir, speed, time, invincible)` (kỹ năng lướt — không tốn hồi chiêu lướt), `is_dashing()`, `get_velocity()`; signal `dash_started`

## Hình nhân vật
- `sprite_offset` (mặc định `(0, -22)` = art 32×48) — vị trí sprite so với chân; `sprite_scale` (mặc định 1) — art lớn hơn chuẩn (vd. từ Pixel Forge) đặt < 1. Player áp dụng trong `_ready`.
- Lớp **A (Pixel Forge)** `hero_a`: art 256×256 thu nhỏ ×0.25, offset `(0, -26)`. Xem [[Nhân vật A từ Pixel Forge]].

## Nguồn modifier
| Nguồn | Ai đặt |
|---|---|
| `equip:<slot>` | EquipmentComponent |
| `status:<id>` | StatusComponent |
| `upgrades` | ProgressionSystem |

## Chỉ số
`max_hp`, `move_speed`, `attack_power`, `armor`, `attack_speed`, `pickup_radius` (tầm hút vật phẩm), `skill_haste` (giảm hồi chiêu), `crit_chance` (tỉ lệ chí mạng), `crit_damage` (hệ số chí mạng), `skill_size` (cỡ kỹ năng — Thần võ +0.4)

## Tín hiệu EventBus
Phát: `player_spawned`, `player_health_changed`, `player_died`, `player_skills_changed`, `player_dashed`, `dash_cooldown_changed`

## Việc tiếp theo
- [x] Lướt né (dash) có i-frame
- [x] Nhiều class (thêm `data/characters/*.tres`)
- [ ] Lớp A: thay idle/run tạm (khung đầu của đòn chém) bằng animation thật xuất từ Pixel Forge
