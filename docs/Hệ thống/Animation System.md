---
tags: [he-thong]
trang-thai: khung
thu-muc: systems/animation/
---
# Animation System
*8 hướng, đánh, di chuyển*

## File
| File | Nhiệm vụ |
|---|---|
| `animation_component.gd` | `AnimationComponent` — chọn animation theo hành động + hướng |
| `core/direction8.gd` | đổi vector → tên hướng |

## Quy ước tên animation
`<hành_động>_<hướng>` — hành động: `idle`, `run`, `attack`, `hurt`, `death`; hướng: `e se s sw w nw n ne`.

## Thứ tự dự phòng
1. `attack_sw`
2. `attack_se` + lật ngang
3. `attack` + lật theo trái/phải
4. (idle/run) → `idle`

→ **Thêm art không cần sửa code.**

## API công khai
`update_locomotion(velocity, facing)` (gọi mỗi frame), `play_action(action, facing)` (đánh/chết — khoá idle/run tới khi xong nếu animation không lặp)

## Hiện trạng
Art tạm có đủ `idle`, `run`, `attack`, `hurt`, `death` (không hướng, lật trái/phải). Player và quái phát `hurt` khi trúng đòn.

## Việc tiếp theo
- [ ] Art 8 hướng thật cho warrior
- [ ] Lớp sprite trang bị chồng lên (phối hợp [[Equipment System]])
