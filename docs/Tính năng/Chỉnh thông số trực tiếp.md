---
tags: [tinh-nang]
trang_thai: Xong
giai_doan: 6
he_thong: "[[Core]]"
nhanh: "tinh-nang/map-1-tan-tich-bac-au"
commit: "b824605"
---
# Chỉnh thông số trực tiếp (Obsidian → game đang chạy)

## Mục tiêu
Sửa 1 con số trong Obsidian là **thấy ngay trong game**, không phải chạy lệnh hay khởi động lại Godot.

## Cách hoạt động
1. Godot → **F5** chạy game (từ thư mục project).
2. Obsidian → mở note `Thông số/...` → sửa cột **Giá trị** → **Ctrl+S** (Obsidian tự lưu cũng được).
3. Khoảng 1–2 giây sau: game ghi số mới vào `data/*.tres` (như "áp dụng thông số"), **chơi lại trận đang chơi**
   với số mới và hiện thông báo *"Đã áp dụng: Quái › Máu tối đa (draugr): 40 → 55"*.
4. Gõ sai (vd `1OO`) → thông báo lỗi, **không ghi gì**, trận không bị khởi động lại.
5. Đang ở menu → menu tự dựng lại với số mới.
6. Trong trận bấm **F5** (cửa sổ game) → áp dụng ngay + chơi lại.

Chỉ có khi chạy thử trong thư mục project — bản xuất cho người chơi không có tính năng này.

## Hệ thống liên quan
- [[Core]] (App tạo `tools/live_tuning/live_tuning.gd`)
- [[00 Cách chỉnh thông số]] (`tools/stats_sync` — thêm hàm `import_notes()` dùng chung)

## Tiêu chí xong
- [x] Sửa máu Draugr 40 → 55 trong note khi game đang chạy → `data/enemies/draugr.tres` đổi, game báo áp dụng
- [x] Smoke test không đổi (không bật khi chạy `--smoke-test`)
