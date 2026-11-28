---
tags: [thong-so, huong-dan]
---
# 00 Cách chỉnh thông số

Mọi con số cân bằng game (máu, sát thương, hồi chiêu, chí mạng, đợt quái...) nằm trong `data/*.tres`.
Có **3 cách** sửa — chọn cách nào cũng được, kết quả như nhau.

## Các note thông số
| Note | Có gì |
|---|---|
| [[Thông số - Nhân vật]] | Máu, tốc độ, công, giáp, **chí mạng**, lướt, tự ngắm của 3 lớp |
| [[Thông số - Kỹ năng]] | Hồi chiêu, sát thương, đẩy lùi, nguyên tố, đạn, bán kính... |
| [[Thông số - Quái]] | Chỉ số quái, EXP, sát thương chạm, pha boss |
| [[Thông số - Đấu trường]] | Nghỉ giữa đợt, số quái từng đợt |
| [[Thông số - Lên cấp và nâng cấp]] | EXP lên cấp, thẻ nâng cấp |
| [[Thông số - Trang bị]] | Chỉ số trang bị |
| [[Thông số - Nguyên tố và hiệu ứng]] | Phản ứng nguyên tố, bỏng/độc/chậm/choáng... |
| [[Thông số - Khác]] | Rung màn hình, khựng hình, ngọc EXP, âm thanh, NPC |

## Cách 0 — Obsidian khi game ĐANG CHẠY (thấy ngay)
1. Godot → **F5** chạy game.
2. Sửa số trong note → lưu. 1–2 giây sau game tự ghi vào `data/*.tres`, **chơi lại trận** với số mới và báo *"Đã áp dụng: ..."*.
3. Gõ sai → game báo lỗi, không ghi gì. Trong cửa sổ game bấm **F5** = chơi lại ngay.

## Cách 1 — Obsidian (dễ nhất)
1. Mở note ở trên, sửa số ở cột **Giá trị**. Không sửa cột **Mã**.
2. Bảo AI: **"áp dụng thông số"** — hoặc tự nhấp đúp file `tools/stats_sync/ap_dung_thong_so.bat`.
3. Mở Godot → **F5** chơi thử.

Gõ sai (vd chữ `1OO` thay vì `100`) → công cụ báo lỗi và **không ghi gì**, sửa lại rồi chạy lại.

## Cách 2 — Godot editor
1. Khung **FileSystem** (góc trái dưới) → mở `data/skills/` → nhấp đúp `frost_bolt.tres`.
2. Khung **Inspector** (bên phải) hiện các ô: *Cooldown*, *Base Damage*, *Power Ratio*... → sửa số.
3. **Ctrl+S** để lưu → **F5** chơi thử.

Tên trong Inspector là tiếng Anh: Cooldown = hồi chiêu, Base Damage = sát thương gốc, Power Ratio = hệ số công, Knockback = đẩy lùi, Crit Chance = tỉ lệ chí mạng. Chỉ số nhân vật nằm trong ô **Base Stats** (bấm vào để mở ra).

## Cách 3 — VS Code
1. Mở `data/skills/frost_bolt.tres`, sửa dòng `cooldown = 2.0` thành `cooldown = 1.5`.
2. **Ctrl+S** → sang Godot (nếu đang mở, Godot tự nạp lại; có hỏi thì chọn **Reload**) → **F5**.

Lưu ý khi sửa `.tres` bằng tay:
- Số thập phân **chỉ dùng dấu chấm** (`1.5`, không phải `1,5`).
- Thông số **không có dòng** nghĩa là đang dùng giá trị mặc định. Muốn đổi thì thêm dòng `ten_thong_so = giá_trị` dưới `[resource]` (tên lấy ở cột **Mã** trong note Obsidian).
- Gõ sai tên → Godot báo lỗi khi chạy. Không chắc thì dùng Cách 1 hoặc 2.

## Sau khi sửa bằng Godot / VS Code
Note Obsidian sẽ cũ đi. Bảo AI **"cập nhật note thông số"**, hoặc cứ làm việc tiếp — đầu mỗi lần làm, AI kiểm tra và tự sinh lại note.

## Lệnh (cho AI)
```
Godot --headless --path . res://tools/stats_sync/stats_sync.tscn -- --check            # xem khác biệt
Godot --headless --path . res://tools/stats_sync/stats_sync.tscn -- --import           # note -> data
Godot --headless --path . res://tools/stats_sync/stats_sync.tscn -- --export [--force] # data -> note
```
