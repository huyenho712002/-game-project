---
tags: [he-thong]
trang-thai: chay
thu-muc: systems/skill/
---
# Skill System
*Kỹ năng, nâng cấp kỹ năng, nguyên tố*

## File
| File | Nhiệm vụ |
|---|---|
| `skill_data.gd` | `SkillData` — dữ liệu kỹ năng |
| `skill_context.gd` | `SkillContext` — thông tin 1 lần thi triển |
| `skill_effect.gd` | `SkillEffect` — lớp gốc mọi scene kỹ năng |
| `skill_caster_component.gd` | `SkillCasterComponent` — slot, hồi chiêu, thi triển |
| `effects/melee_slash.gd/.tscn` | Chém vòng cung |
| `effects/projectile.gd/.tscn` | Đạn bay thẳng |

## Slot
`0` = đòn cơ bản (`CharacterData.basic_attack`), `1..` = `CharacterData.skills`.

## Thêm kỹ năng
- **Cùng dạng** (chém/đạn): chỉ tạo `data/skills/*.tres` — xem [[05 Thêm nội dung bằng dữ liệu]].
- **Dạng mới**: tạo `effects/<tên>.gd` kế thừa `SkillEffect` + `.tscn` có `HitboxComponent`, gọi `configure_hitbox()`, tự `queue_free()` khi xong, gọi `spawn_impact_vfx()` / `spawn_end_vfx()`.

## VFX 4 giai đoạn
`cast_vfx` → `effect_scene` → `impact_vfx` → `end_vfx` (xem [[04 Quy chuẩn đồ hoạ pixel#Hiệu ứng kỹ năng — 4 giai đoạn]])

## Hồi chiêu
`cooldown / attack_speed` nếu `scales_with_attack_speed`, ngược lại `cooldown / (1 + skill_haste)`.

## Phím theo slot
| Slot | Phím |
|---|---|
| 0 | J, Space, chuột trái |
| 1 | K, Q, chuột phải |
| 2 | L, E |
| 3 | I, C |

## API công khai
`setup(basic, skills)`, `try_cast(slot, direction) -> bool`, `is_ready(slot)`, `get_skill(slot)`, `slot_count()`, `get_all_skills()`

## Tín hiệu EventBus
Phát: `skill_cooldown_changed` (khi `report_cooldowns = true`), `skill_cast` (âm thanh — trường `cast_sound`), `vfx_requested`

## Việc tiếp theo
- [ ] Nổ vùng (AoE), lướt chém, triệu hồi
- [ ] Nâng cấp kỹ năng (thêm tia)
- [x] Giảm hồi chiêu (chỉ số `skill_haste`)
- [ ] Nguyên tố + hiệu ứng kết hợp
