---
tags: [game, thu-muc]
---
# 03 Cấu trúc thư mục

```
-game-project/
├── CLAUDE.md                 ← quy tắc cho AI (đọc đầu tiên)
├── .mcp.json                 ← kết nối Godot MCP cho Claude Code
├── project.godot             ← cấu hình Godot (main scene = core/app/app.tscn, autoload, layer)
│
├── core/                     ← [[Core]] khung xương
│   ├── event_bus.gd          ← autoload EventBus
│   ├── game_input.gd         ← autoload GameInput (phím)
│   ├── stat_ids.gd · physics_layers.gd · groups.gd · direction8.gd
│   ├── app/app.tscn          ← MAIN SCENE (F5): menu chính ↔ trận
│   ├── save/                 ← SaveGame (lưu tiến trình), GameSettings (cài đặt)
│   └── game/game.tscn        ← 1 trận đấu
│
├── systems/                  ← mỗi thư mục = 1 hệ thống
│   ├── character/            ← [[Character System]]  (+ player/)
│   ├── combat/               ← [[Combat System]]
│   ├── skill/                ← [[Skill System]]  (+ effects/)
│   ├── enemy_ai/             ← [[Enemy AI System]]  (+ brains/)
│   ├── status/               ← [[Status System]]
│   ├── animation/            ← [[Animation System]]
│   ├── equipment/            ← [[Equipment System]]
│   ├── progression/          ← [[Progression System]]
│   ├── arena/                ← [[Arena System]]
│   ├── vfx/                  ← [[VFX System]]  (+ particles/, damage_number/, rung màn hình)
│   ├── pickup/               ← [[Pickup System]]  ngọc EXP, bình máu, rương
│   ├── props/                ← [[Props System]]  thùng gỗ, thùng nổ, bẫy gai
│   ├── npc/                  ← [[NPC System]]  NPC + dịch vụ
│   └── audio/                ← [[Audio System]]  âm thanh, nhạc
│
├── ui/                       ← [[UI]] main_menu/, hud/, pause_menu/, settings/, dialogue/, level_up/, end_screen/, theme/
│
├── data/                     ← NỘI DUNG GAME (.tres) — xem [[05 Thêm nội dung bằng dữ liệu]]
│   ├── characters/  enemies/  skills/  status/
│   ├── equipment/   upgrades/ progression/  arenas/
│   ├── pickups/  audio/  feel/  combat/ (phản ứng)  npcs/
│   └── catalog.tres         ← lớp + đấu trường hiện ở menu
│
├── assets/                   ← hình ảnh — xem [[04 Quy chuẩn đồ hoạ pixel]]
│   ├── sprites/characters/  enemies/  vfx/  shared/  items/  props/  icons/  equipment/
│   ├── audio/sfx/  audio/music/   ← âm thanh tạm (tools/generate_placeholder_sfx.gd)
│   └── tiles/
│
├── tools/                    ← công cụ phát triển (không thuộc game)
│   ├── generate_placeholder_art.gd   ← vẽ art tạm (code vẽ: placeholder_art/)
│   ├── generate_placeholder_sfx.gd   ← tạo âm thanh tạm (code: placeholder_sfx/)
│   ├── smoke_test.gd                 ← bot tự chơi để kiểm tra lỗi
│   ├── stats_sync/                   ← đồng bộ note docs/Thông số ↔ data/*.tres (+ ap_dung_thong_so.bat)
│   ├── git/update_branch_note.ps1    ← sinh note [[10 Lịch sử nhánh]]
│   └── git_hooks/                    ← hook git gọi script trên sau commit/merge/đổi nhánh
│
└── docs/                     ← TÀI LIỆU (Obsidian) — Godot bỏ qua nhờ .gdignore
    ├── Thiết kế/             ← game NÊN thế nào (bạn viết)
    ├── Tính năng/            ← phiếu việc + Bảng tính năng.base
    ├── Hệ thống/             ← code ĐANG thế nào (AI viết), mỗi hệ thống 1 note
    └── Mẫu/                  ← mẫu phiếu (Obsidian Templates)
```

## Quy tắc đặt tên
| Loại | Quy ước | Ví dụ |
|---|---|---|
| Thư mục, file | `snake_case` | `skill_caster_component.gd` |
| `class_name` | PascalCase | `SkillCasterComponent` |
| Hằng số | UPPER_SNAKE | `BASIC_SLOT` |
| Hàm/biến nội bộ | bắt đầu `_` | `_resolve()` |
| Script dữ liệu | đuôi `_data.gd` | `enemy_data.gd` |
| Component | đuôi `_component.gd` | `health_component.gd` |
| Id trong data | `snake_case` | `&"frost_bolt"` |
