---
tags: [he-thong]
trang-thai: co-ban
thu-muc: systems/equipment/
---
# Equipment System
*Vũ khí, giáp, thay đổi hình ảnh*

## File
| File | Nhiệm vụ |
|---|---|
| `equipment_data.gd` | `EquipmentData` — slot, modifier, mô tả, icon, `overlay_frames` |
| `equipment_visual_component.gd` | `EquipmentVisualComponent` — lớp hình trang bị chồng lên sprite, đồng bộ animation/khung/lật |
| `equipment_component.gd` | `EquipmentComponent` — mỗi slot 1 món |

## Slot
`weapon`, `armor`, `helmet`, `accessory` (thứ tự vẽ: accessory → armor → helmet → weapon)

## API công khai
`equip(item)`, `equip_all(items)`, `unequip(slot)`, `equipped`; signal `equipment_changed(slot, item)`

## Trang bị có sẵn
| id | Slot | Chỉ số | Hình |
|---|---|---|---|
| `rusty_sword` | weapon | +4 tấn công | — |
| `leather_armor` | armor | +1 giáp, +10 máu | — |
| `iron_helmet` | helmet | +3 giáp | mũ sắt |
| `bone_armor` | armor | +30 máu, +1 giáp | giáp vai xương |
| `flame_blade` | weapon | +7 tấn công, +10% tốc đánh | lửa trên tay |
| `wind_cape` | accessory | +12% tốc chạy, −15% hồi chiêu | áo choàng |

Rơi từ Kỵ sĩ xương / boss (rương) → nhặt là mặc luôn (thay món cùng slot) → HUD báo "Nhận trang bị".

## Việc tiếp theo
- [x] Đổi hình ảnh khi mặc (overlay)
- [x] Rơi đồ
- [ ] Túi đồ / so sánh trước khi mặc
