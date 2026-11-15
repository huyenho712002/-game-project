---
tags: [he-thong]
trang-thai: chay
thu-muc: systems/npc/
---
# NPC System
*Nhân vật nói chuyện được + dịch vụ (hồi máu, ban phước)*

## File
| File | Nhiệm vụ |
|---|---|
| `npc_data.gd` | `NpcData` — tên, hình, lời thoại, câu hỏi, dịch vụ, số lần dùng |
| `npc.gd/.tscn` | `Npc` — đứng yên, hiện "[F] tên" khi người chơi lại gần, mở hội thoại |
| `ui/dialogue/dialogue_box.gd/.tscn` | Hộp thoại (thuộc [[UI]]) |

Dữ liệu: `data/npcs/seer.tres` (Bà Đồng — hồi 60% máu, Hầm mộ), `data/npcs/hermit.tres` (Ẩn sĩ — ban phước +25% tấn công, Đầm lầy).

## Luồng
Nhấn **F** gần NPC → `dialogue_requested` → Game tạm dừng, DialogueBox hiện từng trang → trang cuối hỏi **Đồng ý / Thôi** → `dialogue_closed(id, accepted)` → Game bỏ tạm dừng → Npc áp dịch vụ (qua `HealthComponent.heal` / `StatsComponent.add_modifiers` của Player) + `toast_requested`.

## Thêm NPC mới
1. Nhân bản `data/npcs/seer.tres`, sửa tên, lời thoại, dịch vụ.
2. Mở `data/arenas/*.tres` → `props` → thêm `PropPlacement`: `scene = systems/npc/npc.tscn`, `data = <npc mới>`.

## API công khai
`Npc.interact()` · Tín hiệu: phát `dialogue_requested`, `toast_requested`; nghe `dialogue_closed`
