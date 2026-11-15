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
| `shake_camera.gd` | `ShakeCamera` — Camera2D của Player, rung khi nhận `camera_shake_requested` |
| `game_feel.gd` + `game_feel_data.gd` | `GameFeel` — rung màn hình + dừng hình (hit-stop). Thông số: `data/feel/game_feel.tres` |
| `particles/dash_dust.tscn` | Bụi khi lướt |
| `slash_cut.gd` + `particles/slash_cut.tscn` | Vết cắt: đường sáng mảnh vạch qua mục tiêu khi bị chém (impact_vfx của Trảm, Kiếm khí, Thiểm ảnh trảm) |

## Luật
- Không hệ thống nào tự `instantiate` VFX → gửi `EventBus.vfx_requested(scene, pos, rot)`.
- VFX dùng `CanvasItemMaterial` **unshaded** → sáng rực trong môi trường tối.
- `VisualFeedbackComponent` dùng `modulate`; màu gốc quái nằm ở `self_modulate`.

## Tín hiệu EventBus
Nghe: `vfx_requested`, `damage_taken`, `enemy_died`, `player_dashed` · Phát: `camera_shake_requested`

> Hit-stop dùng `Engine.time_scale` (không phải pause), tự trả về 1.0 khi GameFeel bị gỡ.

## Việc tiếp theo
- [x] Rung màn hình, hit-stop
- [ ] Shader viền sáng / tan biến
- [ ] Aura buff, vết tàn ảnh trên sàn
