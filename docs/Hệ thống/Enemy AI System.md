---
tags: [he-thong]
trang-thai: co-ban
thu-muc: systems/enemy_ai/
---
# Enemy AI System
*Creep, Boss, hành vi*

## File
| File | Nhiệm vụ |
|---|---|
| `enemy_data.gd` | `EnemyData` — dữ liệu loại quái |
| `enemy.gd/.tscn` | `Enemy` — quái dùng chung, cấu hình hoàn toàn từ EnemyData |
| `enemy_brain.gd` | `EnemyBrain` — lớp gốc "bộ não" |
| `brains/chase_brain.gd/.tscn` | `ChaseBrain` — đuổi thẳng người chơi |
| `brains/ranged_brain.gd/.tscn` | `RangedBrain` — giữ khoảng cách, đi ngang, bắn kỹ năng slot 0 |
| `brains/charger_brain.gd/.tscn` | `ChargerBrain` — đứng nhấp nháy đỏ rồi lao thẳng |
| `brains/boss_brain.gd/.tscn` | `BossBrain` — boss nhiều pha (`EnemyData.phases`) |
| `boss_phase_data.gd` | `BossPhaseData` — 1 pha: ngưỡng máu, tốc độ, kỹ năng, nhịp ra chiêu, đệ tử, màu |

## Nguyên tắc
- **Brain chỉ trả về vận tốc mong muốn** (`get_desired_velocity`). Không tự di chuyển, không gây sát thương.
- `Enemy` cộng vận tốc brain + đẩy lùi, xử lý chết, phát `enemy_died`, `BrawlerBrain` (brains/brawler_brain): vào cùng hàng với người chơi, nhấp nháy báo trước rồi chém ngang (kỹ năng slot 0) — Draugr dùng. rơi đồ (`loot_table`, `loot_chance` → `equipment_dropped`; `guaranteed_loot` luôn rơi đủ, vd. chìa khoá bản đồ). `EnemyData.sprite_scale` phóng to sprite (biến thể tinh anh).
- Brain ra đòn qua API của Enemy: `cast_skill(slot, dir, target)`, `is_skill_ready(slot)`, `set_warning(on)`. Kỹ năng quái: `EnemyData.skills` (SkillCasterComponent phe địch).
- Boss (`tier` = `boss`/`mini_boss`): phát `boss_spawned`, `boss_health_changed`, `boss_defeated`; ít bị đẩy lùi. Đổi pha → `boss_phase_changed`, bất tử 1s. Gọi đệ tử → `enemy_spawn_requested` (WaveSpawner sinh).
- Sát thương chạm = `ContactHitbox` (HitboxComponent) dùng `contact_damage`, `contact_statuses`.

## Thêm hành vi mới
Tạo `brains/<tên>_brain.gd` kế thừa `EnemyBrain` + `.tscn` → gán vào `EnemyData.brain_scene`.

## Quái hiện có
| id | Cấp | Ghi chú |
|---|---|---|
| `slime` | small | |
| `venom_slime` | small | gây độc khi chạm |
| `skeleton` | normal | giáp 1 |
| `bone_knight` | elite | máu 260, giáp 3, đẩy lùi mạnh, **chắc chắn rơi trang bị** |
| `skeleton_archer` | normal | RangedBrain, bắn `bone_arrow` |
| `ghoul` | normal | ChargerBrain, lao tới đẩy lùi mạnh |
| `ember_slime` | small | chạm gây bỏng; đệ tử của boss |
| `ash_lord` | **boss** | 1400 máu, 3 pha: Thức tỉnh → Cuồng nộ (60%) → Tro tàn bùng cháy (25%); kỹ năng `ash_slam` (báo trước), `ash_volley`, `ash_ring`; gọi slime lửa |

## Việc tiếp theo
- [x] Brain đánh xa, brain lao tới
- [x] Boss nhiều pha + thanh máu boss
- [x] Quái dùng `SkillCasterComponent`
- [ ] Báo trước vị trí sinh quái, quái né đạn
