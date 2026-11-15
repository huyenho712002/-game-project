---
tags: [game, git, huong-dan]
---
# 09 Git — quay về code cũ

> [!info] Git là gì?
> Git chụp lại **ảnh toàn bộ project** mỗi lần "commit" (lưu mốc). Sửa hỏng thì quay về mốc cũ.
> AI được yêu cầu commit **sau mỗi thay đổi** (xem `CLAUDE.md`), message dạng `[Hệ thống] mô tả`.

## Xem lịch sử
**VS Code:** mở thư mục `-game-project` → biểu tượng **Source Control** (nhánh cây, `Ctrl+Shift+G`) → mục **Graph / Commits** ở dưới.
Hoặc chuột phải 1 file → **Open Timeline** để xem file đó thay đổi qua các mốc.

**Lệnh:**
```powershell
git log --oneline
```
```
a1b2c3d [Skill] Thêm kỹ năng Hoả cầu
9f8e7d6 Mốc đầu tiên: bộ khung game
```

## Bỏ những sửa đổi CHƯA commit (AI vừa sửa hỏng)
- VS Code: Source Control → chuột phải file → **Discard Changes**.
- Hoặc nhờ AI: *"bỏ hết thay đổi chưa commit"*.

## Huỷ một commit đã lưu (an toàn, giữ lịch sử)
```powershell
git revert a1b2c3d
```
Tạo một mốc mới **đảo ngược** đúng commit đó. Các commit khác giữ nguyên.

## Xem thử code ở mốc cũ (không mất gì)
```powershell
git switch --detach 9f8e7d6   # xem/chơi thử bản cũ
git switch main               # quay lại bản mới nhất
```

## Cách nói với AI
- *"Commit lại thành mốc trước khi sửa"*
- *"Kỹ năng Hoả cầu bị lỗi, revert commit đó"*
- *"Cho tôi xem lịch sử commit của Skill System"*

## GitHub (lưu trên mạng)
Git trên máy đã đủ để quay về code cũ. Đẩy lên GitHub để **mất máy vẫn còn code**:
VS Code → Source Control → **Publish Branch** → đăng nhập GitHub → chọn *private repository*.
