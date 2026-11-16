---
tags: [tinh-nang]
trang_thai: Xong
giai_doan: 5
he_thong: "[[Character System]]"
nhanh: "tinh-nang/character-hero-a-pixel-forge"
commit: "e00144a"
---
# Nhân vật A từ Pixel Forge

## Mục tiêu
Đưa nhân vật pixel art "A" (`hero_a`) làm bằng tool Pixel Forge vào game để chơi thử — một lớp mới trong menu chọn lớp, không thay đổi các lớp cũ.

## Cách hoạt động
- Menu chính → chọn lớp **A (Pixel Forge)** → vào trận như các lớp khác.
- Nhân vật có 8 hướng (5 hướng vẽ + 3 hướng lật). Đòn đánh (J) phát animation chém 6 khung của tool.
- Bản xuất từ tool mới có animation `attack_1` → tạm dùng khung đầu của đòn chém làm `idle` / `run` (đứng yên, không nhún). Xuất thêm idle/run từ tool rồi ghi đè `hero_a.png` + `hero_a_frames.tres` là xong, không cần sửa code.
- Art gốc 256×256 (thân cao 183 px) lớn hơn chuẩn game 32×48 → thu nhỏ ×0.25 (≈ 46 px) bằng trường mới `sprite_scale` trong `CharacterData`.

## Con số
- `sprite_scale` = 0.25, `sprite_offset` = (0, -26) (chân chạm gốc toạ độ)
- Chỉ số + kỹ năng: giống Chiến binh (tạm thời)

## Hệ thống liên quan
- [[Character System]] (CharacterData: `sprite_scale`, `sprite_offset`; Player áp dụng)
- [[Animation System]] (dùng quy ước tên có sẵn, không sửa code)

## Tiêu chí xong
- [x] Chọn được lớp A trong menu, vào trận thấy nhân vật đúng chân, đổi hướng theo di chuyển
- [x] Đánh (J) phát animation chém đúng hướng
- [x] Smoke test `--smoke-class=hero_a` không lỗi; 4 lớp cũ không đổi
