---
tags: [game, huong-dan, cong-cu]
---
# 11 Làm việc với Godot, Obsidian, AI

> [!info] Một thư mục, nhiều công cụ
> Toàn bộ game nằm trong `D:\Project Game\-game-project`. Godot, VS Code, Obsidian và AI **cùng mở chung thư mục này**. Bất cứ ai sửa và **lưu** file thì Git đều thấy → AI đọc được chỗ đã sửa bằng `git diff`.

## Sửa cái gì ở đâu
| Muốn làm | Dùng | Ghi chú |
|---|---|---|
| Kéo thả node, đổi vị trí, va chạm, ánh sáng | **Godot** — mở file `.tscn` | Nhấn **Ctrl+S** để lưu ra file |
| Chỉnh chỉ số (máu, sát thương, chí mạng, hồi chiêu, đợt quái) | **Obsidian** — note `Thông số/` · hoặc **Godot** Inspector · hoặc **VS Code** sửa `data/*.tres` | Xem [[00 Cách chỉnh thông số]] |
| Gán hình / animation cho nhân vật | **Godot** — `assets/sprites/characters/<tên>_frames.tres` (SpriteFrames) | Nhân vật dùng hình nào khai báo trong `data/characters/warrior.tres` |
| Vẽ pixel art | **Pixelorama** (miễn phí) / Aseprite / LibreSprite | Godot không vẽ được. Lưu PNG vào `assets/sprites/<loại>/` theo [[04 Quy chuẩn đồ hoạ pixel]] |
| Code `.gd` | **VS Code** (hoặc nhờ AI) | Obsidian không hiện file `.gd` |
| Thiết kế, ghi chú, ý tưởng | **Obsidian** — thư mục `docs/` | |
| Quản lý tính năng | **Obsidian** — [[Bảng tính năng.base|Bảng tính năng]] (phiếu trong `Tính năng/`) | Mẫu phiếu: `Mẫu/Phiếu tính năng` |
| Viết thiết kế game | **Obsidian** — `Thiết kế/` | Bắt đầu từ [[Tầm nhìn game]] |
| Giao việc cho AI | **Obsidian** — [[Yêu cầu cho AI]] | |
| Xem lịch sử, nhánh | **Obsidian** — [[10 Lịch sử nhánh]] · **VS Code** — Source Control | |

> [!warning] Đừng chạy lại `tools/generate_placeholder_art.gd` khi đã có art thật — nó **ghi đè** PNG.

## Bạn tự sửa xong → AI hiểu thế nào?
1. Sửa trong Godot/Obsidian và **lưu**.
2. Nói với AI, ví dụ: *"tôi vừa chỉnh máu quái trong Godot, kiểm tra giúp"*.
3. AI đọc `git diff` → kể lại bằng lời bạn đã sửa gì → chạy kiểm tra game (smoke test) → lưu mốc `[Người dùng] ...`.

Sửa hỏng? Nói *"bỏ thay đổi vừa rồi"* hoặc xem [[09 Git - quay về code cũ]].

## Lưu ý khi Godot đang mở
- AI sửa file `.tscn` / `.tres` → Godot hỏi **"Files have been modified outside Godot"** → chọn **Reload**.
- Đang sửa dở 1 scene trong Godot (chưa lưu) → lưu trước rồi mới nhờ AI sửa cùng scene đó, không thì hai bên ghi đè nhau.
- Một số node được **tạo bằng code** lúc chạy game nên không thấy trong editor — muốn đổi thì hỏi AI.

## Kết nối của AI
| Công cụ | AI làm được gì |
|---|---|
| VS Code | Đọc/sửa mọi file, chạy lệnh git |
| Obsidian | Không cần kết nối riêng — AI sửa file `.md` thì Obsidian tự hiện |
| Godot (dòng lệnh) | Chạy kiểm tra game tự động (smoke test), chụp ảnh màn hình |
| Godot MCP | Chạy/dừng game, đọc lỗi trực tiếp — cần Node.js (đã cài); nếu báo lỗi kết nối thì **tắt hẳn VS Code rồi mở lại** |
| GitHub | Đẩy code lên sau mỗi lần gộp vào `main` |
