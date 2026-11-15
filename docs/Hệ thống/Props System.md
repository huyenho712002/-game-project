---
tags: [he-thong]
trang-thai: chay
thu-muc: systems/props/
---
# Props System
*Vật thể môi trường tương tác: thùng gỗ, thùng nổ, bẫy gai*

## File
| File | Nhiệm vụ |
|---|---|
| `destructible_prop.gd` | `DestructibleProp` — vật phá được: chặn đường + chặn đạn, nhận đòn người chơi, vỡ → rơi máu / tung kỹ năng |
| `crate.tscn` | Thùng gỗ: 18 máu, 35% rơi bình máu (+25) |
| `explosive_barrel.tscn` | Thùng nổ: 10 máu, vỡ → `data/skills/barrel_blast.tres` (nổ lửa 56px, 28 sát thương quái) |
| `spike_trap.gd/.tscn` | `SpikeTrap` — nghỉ → nhấp nháy báo trước → trồi gai đâm **cả người lẫn quái** |

## Đặt vào đấu trường
`ArenaData.props` = danh sách `PropPlacement` (`scene`, `position`, `data`). Arena tạo lúc `setup()`.
Thêm vật mới: mở `data/arenas/*.tres` → `props` → thêm phần tử, chọn scene + toạ độ.

## Luật
- Thân vật nằm layer `world` → chặn di chuyển và đạn (`detect_world`).
- Hurtbox phe `ENEMY` → chỉ đòn người chơi phá được (quái không phá).
- Thùng nổ có `SkillCasterComponent` phe người chơi → vụ nổ chỉ hại quái (và thùng khác → nổ dây chuyền).

## Tín hiệu EventBus
Phát: `heal_dropped`, `vfx_requested`, `skill_cast` (qua SkillCaster)
