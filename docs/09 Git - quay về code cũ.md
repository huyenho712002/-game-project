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

## Nhánh — làm tính năng mới mà không phá bản đang chạy
> [!tip] Hình dung
> `main` = **bản chính, luôn chơi được**. Làm tính năng mới thì tách ra một **nhánh phụ** (bản sao để thử). Xong và chạy ổn mới **merge** (gộp) vào `main`. Hỏng thì bỏ nhánh, `main` không sao.

Tên nhánh: `tinh-nang/<hệ-thống>-<mô-tả>` (không dấu), ví dụ `tinh-nang/skill-hoa-cau`.
```powershell
git switch -c tinh-nang/skill-hoa-cau   # tạo nhánh mới và chuyển sang
git switch main                         # quay về nhánh chính
git merge --no-ff tinh-nang/skill-hoa-cau  # gộp nhánh vào main
git branch                              # xem các nhánh, dấu * = đang ở đâu
```
VS Code: góc dưới bên trái có tên nhánh đang ở → bấm vào để đổi nhánh.
Nói với AI: *"làm Hoả cầu trên nhánh mới"*, *"xong rồi, gộp vào main"*, *"bỏ nhánh này, quay về main"*.

**Xem sơ đồ nhánh trong Obsidian:** [[10 Lịch sử nhánh]] — tự cập nhật sau mỗi commit.

## GitHub (lưu trên mạng)
Git trên máy đã đủ để quay về code cũ. Đẩy lên GitHub để **mất máy vẫn còn code**.

**Lần đầu (chỉ 1 lần):** VS Code → Source Control (`Ctrl+Shift+G`) → **Publish Branch** → đăng nhập GitHub → chọn **private repository**.
Từ đó AI tự đẩy (push) sau mỗi lần gộp vào `main`.

**Xem chỗ đã sửa trên web:** github.com → repo → **Commits** → bấm 1 commit → dòng **xanh** = thêm, **đỏ** = xoá.
**Xem chỗ đang sửa (chưa commit):** VS Code → Source Control → bấm vào file → hiện 2 cột cũ/mới.

**Máy khác / cài lại máy:** `git clone <link repo>` → chạy `git config core.hooksPath tools/git_hooks` để bật sơ đồ nhánh tự động.
