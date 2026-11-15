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
| J / Space / chuột trái | Đòn cơ bản (Chém) |
| K / Q / chuột phải | Kỹ năng 1 (Băng tiễn — bắn xa, làm chậm, hồi 2s) |
| L / E | Kỹ năng 2 |
| I / C | Kỹ năng 3 |
| Shift | Lướt né (bất tử trong lúc lướt) |
| Chuột / Enter | Chọn nâng cấp khi lên cấp |
| R | Chơi lại khi thắng/thua |

> [!tip] Ngắm
> Ra đòn bằng **chuột** → bắn về phía con trỏ. Bằng **bàn phím** (J/K/L/I) → bắn theo hướng nhân vật đang nhìn, tự ngắm vào quái gần nhất phía trước.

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
[SMOKE] 40.0s | kết quả: đang chạy | đợt: 3 | giết: 21 | lên cấp: 4 | lượt trúng đòn: 35 | nhặt: 35 | lướt: 15
```
Thêm `--smoke-seconds=180` để chạy lâu hơn.

## Gặp lỗi?
- Godot báo lỗi đỏ ở tab **Output / Debugger** → copy nguyên văn gửi cho AI.
- Ghi rõ: đang làm gì thì lỗi, hệ thống nào (xem [[00 Trang chủ]]).
