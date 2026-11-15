---
tags: [game, du-lieu, huong-dan]
---
# 05 Thêm nội dung bằng dữ liệu

> [!tip] Nguyên tắc
> Thêm quái, kỹ năng, nâng cấp, đợt quái **không cần viết code** — chỉ tạo/chỉnh file `.tres` trong Godot.
> Cách nhanh nhất: **nhân bản** file có sẵn (chuột phải → *Duplicate*) rồi sửa trong Inspector.

## Bảng dữ liệu
| Muốn | Thư mục | Script dữ liệu | Mẫu |
|---|---|---|---|
| Nhân vật/class | `data/characters/` | `CharacterData` | `warrior.tres` |
| Quái | `data/enemies/` | `EnemyData` | `slime.tres`, `bone_knight.tres` |
| Kỹ năng | `data/skills/` | `SkillData` | `basic_slash.tres`, `frost_bolt.tres` |
| Hiệu ứng trạng thái | `data/status/` | `StatusEffectData` | `slow.tres`, `poison.tres`, `stun.tres` |
| Trang bị | `data/equipment/` | `EquipmentData` | `rusty_sword.tres` |
| Nâng cấp khi lên cấp | `data/upgrades/` | `UpgradeData` | `might.tres` |
| Đường EXP + kho nâng cấp | `data/progression/` | `ProgressionData` | `default_progression.tres` |
| Đấu trường + đợt quái + vật thể | `data/arenas/` | `ArenaData` | `arena_01.tres` |
| NPC | `data/npcs/` | `NpcData` | `seer.tres` |
| Phản ứng nguyên tố | `data/combat/` | `ReactionTable` | `reactions.tres` |
| Danh sách ở menu | `data/` | `GameCatalog` | `catalog.tres` |
| Âm thanh sự kiện | `data/audio/` | `SoundBank` | `sound_bank.tres` |
| Rung màn hình, hit-stop | `data/feel/` | `GameFeelData` | `game_feel.tres` |
| Vật phẩm rơi | `data/pickups/` | `PickupData` | `pickups.tres` |

## Ví dụ 1 — Thêm quái mới "Dơi máu"
1. Đặt ảnh `assets/sprites/enemies/blood_bat.png` (+ tạo `blood_bat_frames.tres`).
2. Nhân bản `data/enemies/slime.tres` → `blood_bat.tres`.
3. Inspector: `id = blood_bat`, `display_name`, `sprite_frames`, chỉ số trong `base_stats`.
4. Mở `data/arenas/arena_01.tres` → `waves` → thêm `WaveEntry` với `enemy = blood_bat.tres`.

## Ví dụ 2 — Thêm nâng cấp
1. Nhân bản `data/upgrades/might.tres` → `crit_mastery.tres`, sửa tên/mô tả/modifier.
2. Mở `data/progression/default_progression.tres` → kéo file mới vào `upgrade_pool`.

## Ví dụ 3 — Kỹ năng gây độc
Nhân bản `frost_bolt.tres`, đổi `statuses` thành `poison.tres`, đổi `impact_vfx`.
Kỹ năng **dạng mới** (nổ vùng, lướt, triệu hồi...) thì cần scene mới trong `systems/skill/effects/` — nhờ AI làm theo [[Skill System]].

## Ví dụ 4 — Thêm lớp nhân vật
1. Nhân bản `data/characters/mage.tres`, sửa tên, mô tả, chỉ số, đòn cơ bản + 3 kỹ năng.
2. Mở `data/catalog.tres` → kéo file mới vào `characters` → hiện ở menu.

## Ví dụ 5 — Thêm đấu trường
1. Nhân bản `data/arenas/arena_02.tres`, sửa `id`, tên, mô tả, `required_arena` (thắng đấu trường nào mới mở), sàn, màu, đợt quái, `props`.
2. Thêm vào `data/catalog.tres` → `arenas`.

## Ví dụ 6 — Boss mới
Nhân bản `data/enemies/ash_lord.tres`: `tier = boss`, `brain_scene = boss_brain.tscn`, `skills`, `phases` (mỗi pha: ngưỡng máu, tốc độ, kỹ năng dùng, nhịp ra chiêu, đệ tử, màu). Xem [[Enemy AI System]].

## StatModifier — cách cộng chỉ số
- `stat`: chọn trong danh sách (max_hp, move_speed, attack_power, armor, attack_speed, pickup_radius, skill_haste)
- `flat`: cộng thẳng (+5)
- `percent`: phần trăm (0.2 = +20%, -0.4 = −40%)
- Công thức: `(gốc + tổng flat) × (1 + tổng percent)`

## Công thức đang dùng
- Sát thương kỹ năng = `base_damage + attack_power × power_ratio`
- Sát thương nhận = `max(1, sát thương × hệ số phản ứng − giáp)` (xem [[Combat System#Nguyên tố & phản ứng]])
- Hồi chiêu đòn đánh = `cooldown ÷ attack_speed` (nếu `scales_with_attack_speed`), kỹ năng = `cooldown ÷ (1 + skill_haste)`
- EXP lên cấp L = `base_exp × exp_growth^(L−1)`
