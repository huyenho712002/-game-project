---
tags: [tinh-nang]
trang_thai: Xong
giai_doan: 5
he_thong: "Công cụ"
nhanh: "tinh-nang/thong-so-obsidian"
commit: "c2234a8"
---
# Thông số trong Obsidian

## Mục tiêu
Xem và chỉnh mọi con số cân bằng game (máu, sát thương, chí mạng, hồi chiêu, đợt quái...) ngay trong Obsidian, không cần mở Godot hay đọc code.

## Cách hoạt động
- 8 note `Thông số/` tự sinh từ `data/*.tres`, mỗi thứ 1 bảng: Thông số | Giá trị | Giải thích | Mã.
- Người dùng sửa cột Giá trị → nói *"áp dụng thông số"* (hoặc nhấp đúp `tools/stats_sync/ap_dung_thong_so.bat`) → số được ghi vào `.tres`.
- Gõ sai → báo lỗi, không ghi gì. Sửa `.tres` bằng Godot/VS Code → AI sinh lại note.

## Con số
- Không có.

## Hệ thống liên quan
- [[00 Cách chỉnh thông số]]

## Tiêu chí xong
- [x] Đủ nhân vật, kỹ năng, quái, đấu trường, nâng cấp, trang bị, nguyên tố, cảm giác đánh
- [x] Sửa note → áp dụng vào data → game chạy đúng
- [x] Không ghi đè chỗ người dùng sửa chưa áp dụng
