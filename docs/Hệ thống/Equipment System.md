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
| `equipment_data.gd` | `EquipmentData` — slot, modifier, icon, `overlay_frames` (dự kiến) |
| `equipment_component.gd` | `EquipmentComponent` — mỗi slot 1 món |

## Slot
`weapon`, `armor`, `accessory`

## API công khai
`equip(item)`, `equip_all(items)`, `unequip(slot)`, `equipped`; signal `equipment_changed(slot, item)`

## Hiện trạng
Warrior khởi đầu với `rusty_sword` (+4 tấn công) và `leather_armor` (+1 giáp, +10 máu). Trang bị chỉ cộng chỉ số.

## Việc tiếp theo
- [ ] Đổi hình ảnh: AnimatedSprite2D phụ dùng `overlay_frames`, đồng bộ với [[Animation System]]
- [ ] Rơi đồ / túi đồ
