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
- Bấm **F5** (hoặc nút ▶ góc trên phải). Main scene là `core/app/app.tscn` → vào **Menu chính** → Chơi → chọn lớp + đấu trường → Vào trận.
- Tiến trình (đấu trường đã thắng, kỷ lục) + cài đặt lưu ở `%APPDATA%Godotpp_userdataGame Projectsave.cfg`. Xoá file này = chơi lại từ đầu.
- Dừng: **F8** hoặc đóng cửa sổ game.
- **Chỉnh thông số khi đang chơi**: sửa note `Thông số/...` trong Obsidian rồi lưu → game tự áp dụng và chơi lại trận. Trong cửa sổ game bấm **F5** = chơi lại ngay. Xem [[Chỉnh thông số trực tiếp]].

## Điều khiển
| Phím | Tác dụng |
|---|---|
| W A S D / mũi tên | Di chuyển 8 hướng |
| J / chuột trái | Đòn cơ bản (Chém) |
| Space | Nhảy (bay qua đòn đánh dưới đất) — lớp có `jump_height` > 0 |
| K / Q / chuột phải | Kỹ năng 1 (Băng tiễn — bắn xa, làm chậm, hồi 2s) |
| L / E | Kỹ năng 2 |
| I / C | Kỹ năng 3 |
| Shift | Lướt né (bất tử trong lúc lướt) |
| Chuột / Enter | Chọn nâng cấp khi lên cấp |
| F | Nói chuyện với NPC / sang trang hội thoại |
| Esc / P | Tạm dừng (Tiếp tục, Cài đặt, Chơi lại, Về menu) |
| R | Chơi lại khi thắng/thua |

> [!tip] Ngắm
> Ra đòn bằng **chuột** → bắn về phía con trỏ. Bằng **bàn phím** (J/K/L/I) → bắn theo hướng nhân vật đang nhìn, tự ngắm vào quái gần nhất phía trước.

## Lớp nhân vật
Chiến binh (mặc định), Pháp sư, Thợ săn — mỗi lớp 1 đòn cơ bản + 3 kỹ năng (K, L, I).
Kết hợp nguyên tố để tạo **phản ứng**: ví dụ Băng tiễn làm chậm → Chém lửa = **TAN CHẢY** (×2 sát thương).

## Mục tiêu
Thắng **Hầm mộ** → mở **Đầm lầy độc** → thắng tiếp → mở **Ngai Tro tàn** (boss Chúa tể Tro tàn, 3 pha). Kỵ sĩ xương và boss rơi **rương trang bị**. Đập thùng gỗ có thể ra bình máu; thùng đỏ phát nổ gây sát thương quái.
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
Tham số thêm (đặt sau `--smoke-test`):
| Tham số | Tác dụng |
|---|---|
| `--smoke-seconds=180` | Chạy lâu hơn |
| `--smoke-class=mage` | Chọn lớp (`warrior`, `mage`, `ranger`) |
| `--smoke-arena=arena_03` | Chọn đấu trường |
| `--smoke-wave=3` | Bắt đầu từ đợt 3 (thử boss nhanh) |
| `--smoke-god` | Bot bất tử (để đi hết các pha boss) |

Chụp ảnh màn chọn lớp + đấu trường: `... --path . -- --smoke-menu-shot=D:/anh/menu.png` (không dùng `--headless`).
Bot còn tự thử: nói chuyện NPC, mở/đóng menu tạm dừng, chơi lại → về menu → vào lại trận.

Ví dụ thử boss: `... -- --smoke-test --smoke-class=mage --smoke-arena=arena_03 --smoke-wave=3 --smoke-god --smoke-seconds=120`

## Gặp lỗi?
- Godot báo lỗi đỏ ở tab **Output / Debugger** → copy nguyên văn gửi cho AI.
- Ghi rõ: đang làm gì thì lỗi, hệ thống nào (xem [[00 Trang chủ]]).
