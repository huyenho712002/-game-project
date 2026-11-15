---
tags: [game, huong-dan]
---
# 08 Hướng dẫn chạy thử

## Mở project trong Godot
1. Mở `D:\Tools\Godot\Godot_v4.7.2-stable_win64.exe`.
2. Trong *Project Manager*: chọn **Game Project** (`D:\Project Game\-game-project`) → **Edit**.
   - Nếu không thấy: bấm **Import** → chọn file `project.godot` trong thư mục trên.
3. Lần đầu mở, Godot sẽ import ảnh mất vài giây.

## Chạy game
- Bấm **F5** (hoặc nút ▶ góc trên phải). Main scene là `core/game/game.tscn`.
- Dừng: **F8** hoặc đóng cửa sổ game.

## Điều khiển
| Phím | Tác dụng |
|---|---|
| W A S D / mũi tên | Di chuyển 8 hướng |
| Chuột trái / Space | Chém (ngắm theo chuột) |
| Chuột phải / Q | Băng tiễn — làm chậm (hồi 2.5s) |
| Chuột / Enter | Chọn nâng cấp khi lên cấp |
| R | Chơi lại khi thắng/thua |

## Mục tiêu
Sống sót qua **4 đợt quái**. Đợt cuối có **Kỵ sĩ xương** (quái tinh anh).
Slime tím gây **độc** (nhân vật nhuộm xanh lá, mất máu dần).

## Kiểm tra tự động
Bot tự chơi để phát hiện lỗi (mở PowerShell trong thư mục project):
```powershell
D:\Tools\Godot\Godot_v4.7.2-stable_win64.exe --headless --path . -- --smoke-test
```
Kết quả mẫu:
```
[SMOKE] 76.4s | kết quả: THẮNG | đợt: 4 | giết: 49 | lên cấp: 7 | lượt trúng đòn: 110
```
Thêm `--smoke-seconds=180` để chạy lâu hơn.

## Gặp lỗi?
- Godot báo lỗi đỏ ở tab **Output / Debugger** → copy nguyên văn gửi cho AI.
- Ghi rõ: đang làm gì thì lỗi, hệ thống nào (xem [[00 Trang chủ]]).
