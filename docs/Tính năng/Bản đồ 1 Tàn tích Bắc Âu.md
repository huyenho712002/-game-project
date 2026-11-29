---
tags: [tinh-nang]
trang_thai: Xong
giai_doan: 6
he_thong: "[[Arena System]]"
nhanh: "tinh-nang/map-1-tan-tich-bac-au"
commit: "b824605, 37c1271, 827402c (merge 562ff74)"
---
# Bản đồ 1 — Tàn tích Bắc Âu (chinh phục bản đồ)

## Mục tiêu
Game chuyển sang **chinh phục từng bản đồ**: hạ quái → đánh boss → mang chiến lợi phẩm về → dùng nó mở và đánh bản đồ tiếp theo.
Bản đồ đầu tiên dùng art thật ngoài `D:\Project Game` (hình nền, quái, vật phẩm, nhân vật Bắc Âu).

## Cách hoạt động
- **Kiểu chơi: beat'em up cuộn ngang 2.5D** — đi từ trái sang phải qua 4 màn hình; đi lên/xuống trong dải đường; J chém, K/L/I kỹ năng, **Space nhảy** (bay qua đòn), Shift lướt.
- 4 toán quái chặn đường (x = 480 / 1440 / 2400 / 3360): tới nơi thì màn hình khoá, quái tràn vào từ 2 bên; hạ hết → "TIẾN LÊN ➜".
  Toán 1: 4 Draugr · Toán 2: 7 Draugr · Toán 3: 5 Draugr + Thủ lĩnh · Cuối đường: **Jötunn Băng** cạnh rương báu.
- Draugr đi vào cùng hàng với bạn, **nhấp nháy rồi chém** → đi lệch hàng, nhảy hoặc lướt để né.
- Menu → **Chơi** → chọn lớp (mặc định **Chiến binh Bắc Âu**) + **Bản đồ** → Vào trận.
- **Bản đồ 1 — Tàn tích Bắc Âu**: hình nền vẽ sẵn nhiều lớp (cực quang, phế tích, hồ băng), tuyết rơi, sét xa, rune phát sáng.
  Chỉ đi trong dải tuyết phía dưới (tường vô hình); camera thấy cả phế tích phía trên. Lớp trời/núi trôi nhẹ khi chạy ngang (chiều sâu).
- 3 đợt: **6 Draugr** → **12 Draugr + Thủ lĩnh Draugr** (to, lao tới) → **Boss Jötunn Băng** (3 pha: Nện băng, Vòng mảnh băng, Vòng băng; gọi Draugr ở pha 2–3).
- Boss **luôn rơi Đá Rune Băng** (+ 1 món ngẫu nhiên). Draugr thỉnh thoảng rơi Kiếm Rune / Khiên tròn.
- Nhặt trang bị → mặc ngay, icon đúng món đồ nằm trên sàn.
- **Thắng** → mọi món nhặt được vào **Kho đồ**, bộ đang mặc thành **bộ mang theo** cho trận sau (menu hiện "Mang theo: ...").
  **Thua** → mất đồ nhặt trong trận (màn kết thúc báo số món bị mất).
- **Bản đồ 2 (Hầm mộ)** mở khi: thắng Tàn tích Bắc Âu **và** có Đá Rune Băng. Bản đồ khoá vẫn bấm xem được điều kiện.

## Con số (sửa trong [[Thông số - Quái]], [[Thông số - Đấu trường]], [[Thông số - Trang bị]], [[Thông số - Nhân vật]])
- Chiến binh Bắc Âu: máu 120, tốc 92, công 10, giáp 1 — mang Rìu Viking (+6 công)
- Draugr: máu 40, chạm 9 · Thủ lĩnh Draugr: máu 240, chạm 16, luôn rơi đồ · Jötunn Băng: máu 1100, giáp 3
- Kiếm Rune +9 công +8% chí mạng · Khiên tròn +3 giáp +25 máu · Đá Rune Băng +25% sát thương chí mạng
- Vùng đi được: `walk_area = Rect2i(20, 330, 3800, 175)` (dải đường dài 4 màn hình; mép dưới chừa chỗ thanh kỹ năng)

## Art (gói `D:\Project Game\game_assets.zip`)
- Nhập / cập nhật: `Godot --headless --path . -s res://tools/art_import/import_game_assets.gd -- "D:/Project Game/game_assets.zip"` rồi `--import`.
  Tải bản zip mới → chạy lại là xong (ghi đè ảnh cùng tên), không sửa code.
- Nhân vật + quái: animation thật 8 hướng (idle, run/walk, attack, hurt, death), ô 192px, **giữ nguyên pixel**. Jötunn phóng ×2 (`sprite_scale = 2`).
- Nền: 5 lớp, **ép đúng lưới pixel 2×2 + 32 màu** (`tools/art_import/pixel_grid.gd`; import zip tự làm, chạy tay: `-s res://tools/art_import/pixelate_backdrop.gd -- assets/maps/norse_ruins 32`). Tiền cảnh (rễ cây) chỉ ở đầu + cuối màn.
- Nhân vật + quái: **viền đen 1 pixel + ánh trăng hắt mép** (`assets/shaders/character_outline.gdshader`) → tách khỏi nền; animation 8 hướng giữ nguyên.
- Giới hạn của art hiện tại (không sửa được bằng code): các khung trong cùng animation vẽ không khớp nhau (mũ/rìu đổi giữa khung), idle/hurt chỉ 2 khung → cần art vẽ từ 1 dáng gốc.
- Nền gốc: scene game `assets/maps/norse_ruins/norse_ruins.tscn` thêm đèn (lò lửa, rune, hồ băng), vignette, tuyết.
- Vật trang trí (`assets/props/norse/`): thông tuyết, cột đổ, cờ chiến, đuốc lửa/đuốc băng (có đèn, `lit/`), thùng gỗ, cây chết, cây phát sáng — đặt trong `data/arenas/norse_ruins.tres › props`, xếp trước/sau nhân vật theo y.
- Icon 48px: rìu, kiếm rune, khiên, đá rune, mũ sừng, bùa Mjölnir **đang dùng**; bình máu/mana, vàng, chìa sắt, cuộn giấy cổ, thịt nướng, rương báu **chưa dùng** (chưa có túi đồ tiêu hao / tiền / rương).

## Hệ thống liên quan
- [[Arena System]] (hình nền vẽ sẵn, vùng đi được, điều kiện mở bằng vật phẩm)
- [[Core]] (SaveGame: Kho đồ + bộ mang theo; GameCatalog: danh sách trang bị; Game: giữ/mất chiến lợi phẩm)
- [[Enemy AI System]] (`sprite_scale`, `guaranteed_loot`) · [[Pickup System]] (icon món đồ, `item_collected`)
- [[UI]] (menu Bản đồ, màn kết thúc báo chiến lợi phẩm)

## Tiêu chí xong
- [x] Bản đồ 1 hiện đúng hình nền, nhân vật/quái đứng đúng chân trên tuyết
- [x] 3 đợt + boss 3 pha chạy hết, thắng được (`--smoke-arena=norse_ruins --smoke-god --smoke-seconds=240`)
- [x] Boss rơi Đá Rune Băng; thắng → vào Kho đồ, mở Bản đồ 2
- [x] Các lớp và đấu trường cũ vẫn chạy (smoke test)
