---
tags: [he-thong]
trang-thai: co-ban
thu-muc: systems/vfx/
---
# VFX System
*Particle, shader, hiệu ứng*

## File
| File | Nhiệm vụ |
|---|---|
| `vfx_spawner.gd` | `VfxSpawner` — sinh mọi VFX (node trong Game) |
| `visual_feedback_component.gd` | Nháy trắng khi trúng đòn, nhuộm màu theo status |
| `particles/one_shot_particles.gd` | Hạt bắn 1 lần rồi tự xoá |
| `particles/hit_spark.tscn` | Tia lửa khi chém trúng |
| `particles/frost_burst.tscn` | Nổ băng |
| `particles/death_burst.tscn` | Hồn tím bay lên khi quái chết |
| `damage_number/` | Số sát thương bay lên |

## Luật
- Không hệ thống nào tự `instantiate` VFX → gửi `EventBus.vfx_requested(scene, pos, rot)`.
- VFX dùng `CanvasItemMaterial` **unshaded** → sáng rực trong môi trường tối.
- `VisualFeedbackComponent` dùng `modulate`; màu gốc quái nằm ở `self_modulate`.

## Tín hiệu EventBus
Nghe: `vfx_requested`, `damage_taken`, `enemy_died`

## Việc tiếp theo
- [ ] Rung màn hình, hit-stop
- [ ] Shader viền sáng / tan biến
- [ ] Aura buff, vết tàn ảnh trên sàn
