---
tags: [game, nhat-ky]
---
# 07 Nhật ký thay đổi

> Mỗi thay đổi thêm **1 dòng ở trên cùng** bảng. AI bắt buộc ghi sau mỗi lần sửa.

| Ngày | Hệ thống | Thay đổi | File chính |
|---|---|---|---|
| 2026-11-28 | Arena, Core, Công cụ | **Chinh phục bản đồ**: Bản đồ 1 *Tàn tích Bắc Âu* (hình nền vẽ sẵn nhiều lớp + vùng đi được), lớp **Chiến binh Bắc Âu**, quái Draugr / Thủ lĩnh Draugr / boss Jötunn Băng (3 pha), 4 trang bị có icon; boss luôn rơi Đá Rune Băng = chìa khoá Bản đồ 2; **Kho đồ** (thắng mới giữ đồ, bộ đang mặc mang sang trận sau); menu "Bản đồ" hiện điều kiện mở. **Chỉnh thông số trực tiếp**: sửa note Obsidian khi game chạy → tự áp dụng + chơi lại, F5 | systems/arena (map_backdrop), core/save, core/game, core/app, systems/enemy_ai, systems/pickup, ui/main_menu, ui/end_screen, tools/live_tuning, tools/art_import, tools/stats_sync, data/*, assets/maps, art_source |
| 2026-11-16 | Character | Lớp mới **A (Pixel Forge)** `hero_a` (art 8 hướng từ tool Pixel Forge, thu nhỏ ×0.25); `CharacterData` thêm `sprite_offset`, `sprite_scale` | systems/character, data/characters/hero_a.tres, data/catalog.tres, assets/sprites/characters/hero_a* |
| 2026-11-15 | Lớp Samurai | Lớp thứ 4: Trảm (vết cắt), Kiếm khí (nâng cấp to/dài), Thiểm ảnh trảm (lướt chém), Thần võ (biến hình + hào quang). Hệ thống mới: nâng cấp kỹ năng (SkillBonus), chỉ số skill_size, DashComponent.force_dash, effect dash_strike/self_buff, VFX vết cắt. Art tạm samurai | systems/skill, systems/progression, systems/character, systems/vfx, data/*, tools/placeholder_art/samurai.gd |
| 2026-11-15 | Công cụ | Thông số trong Obsidian: 8 note `docs/Thông số/` tự sinh từ data, sửa cột Giá trị rồi --import ghi vào .tres (kiểm lỗi, không ghi đè sửa chưa áp dụng), file .bat nhấp đúp | tools/stats_sync/, docs/Thông số/, CLAUDE.md |
| 2026-11-15 | Combat | Chí mạng: chỉ số crit_chance + crit_damage, tung xúc xắc trong DamageCalculator, số vàng to "!", nâng cấp Mắt ưng (+8%), damage_taken thêm is_critical | systems/combat, systems/skill, systems/vfx, core/stat_ids, data/characters, data/upgrades/keen_eye |
| 2026-11-15 | Giai đoạn 4 | App (menu ↔ trận), menu chính chọn lớp + đấu trường, menu tạm dừng, cài đặt, lưu tiến trình + mở khoá đấu trường, màn kết thúc có thống kê, Đầm lầy độc, thùng gỗ/thùng nổ/bẫy gai, NPC + hộp thoại | core/app, core/save, systems/props, systems/npc, ui/*, data/* |
| 2026-11-15 | Giai đoạn 3 | Nguyên tố + 5 phản ứng, nổ vùng/sét chuỗi/bắn quạt/xuyên/kỹ năng nối tiếp, quái dùng kỹ năng, brain bắn xa + lao tới, boss 3 pha + thanh máu boss, trang bị đổi hình + rơi đồ, lớp Pháp sư + Thợ săn, đấu trường boss, chờ nhặt đồ trước khi thắng | systems/combat, skill, enemy_ai, equipment, arena, ui/hud, data/* |
| 2026-11-15 | Giai đoạn 2 | Lướt né, rung màn hình + hit-stop, ngọc EXP phải nhặt, hệ thống âm thanh + âm tạm, thanh kỹ năng, phím K/L/I, tự ngắm bàn phím, art tạm 9 khung, chỉ số pickup_radius/skill_haste | systems/pickup, systems/audio, systems/vfx, systems/character, ui/hud, core, tools |
| 2026-11-15 | Git | Quy trình nhánh + push GitHub, note sơ đồ nhánh tự sinh, hộp thư yêu cầu, hướng dẫn công cụ | CLAUDE.md, .gitignore, tools/git/, tools/git_hooks/, docs/09, docs/11, docs/Yêu cầu cho AI |
| 2026-11-15 | Git | Khởi tạo Git, thêm luật commit vào CLAUDE.md, hướng dẫn quay về code cũ | CLAUDE.md, docs/09 |
| 2026-11-15 | Tất cả | Dựng bộ khung: core, 10 hệ thống, UI, dữ liệu mẫu, art tạm, smoke test, tài liệu Obsidian | toàn bộ project |
