---
tags: [game, trang-chu]
---
# 🗡️ Đấu Trường Tro Tàn — Trang chủ

> [!info] Tóm tắt
> Game **pixel art action RPG đấu trường**: góc nhìn top-down 3/4, di chuyển 8 hướng, phong cách dark fantasy (HD Pixel Art pha Painterly).
> Người chơi chiến đấu qua các **đợt quái**, nhận EXP, **chọn nâng cấp giữa trận**, đánh bại quái tinh anh / boss.

## Tài liệu chia 3 tầng
| Tầng | Thư mục | Trả lời câu hỏi | Ai viết |
|---|---|---|---|
| 🎨 **Thiết kế** | `Thiết kế/` | Game **nên** thế nào? (lời người chơi) | **Bạn** |
| 📋 **Tính năng** | `Tính năng/` | Việc gì cần làm, đang ở đâu? (mỗi việc 1 phiếu) | Bạn tạo, AI cập nhật |
| ⚙️ **Hệ thống** | `Hệ thống/` | Code **đang** thế nào? (file, API, tín hiệu) | **AI** |
| 🔢 **Thông số** | `Thông số/` | Con số **đang** đặt bao nhiêu? (sửa được) | Công cụ tự sinh, **bạn sửa** |

- Bắt đầu: [[Tầm nhìn game]]
- Bảng quản lý: [[Bảng tính năng.base|📋 Bảng tính năng]] (xem dạng bảng / thẻ, lọc *Việc cần làm*)
- Thêm việc mới: tạo note trong `Tính năng/` từ mẫu `Mẫu/Phiếu tính năng` (Ctrl+P → *Templates: Insert template*), điền **Mục tiêu / Cách hoạt động / Con số**, đổi trạng thái thành `Sẵn sàng` → nói với AI *"làm phiếu <tên>"*.
- Việc nhỏ, nhanh: ghi vào [[Yêu cầu cho AI]].
- Chỉnh con số (máu, sát thương, chí mạng, hồi chiêu...): [[00 Cách chỉnh thông số]] → sửa cột **Giá trị** → nói *"áp dụng thông số"*.

## Tài liệu chung
- [[08 Hướng dẫn chạy thử]] — mở và chơi thử game
- [[01 Quy tắc dự án]] — luật để người và AI không sửa lung tung
- [[02 Kiến trúc tổng thể]] — các hệ thống nối với nhau thế nào
- [[03 Cấu trúc thư mục]] — file nào nằm ở đâu
- [[04 Quy chuẩn đồ hoạ pixel]] — kích thước sprite, số frame, đặt tên
- [[05 Thêm nội dung bằng dữ liệu]] — thêm quái/kỹ năng/nâng cấp KHÔNG cần code
- [[06 Lộ trình]] — việc tiếp theo
- [[07 Nhật ký thay đổi]] — lịch sử thay đổi
- [[09 Git - quay về code cũ]] — lưu mốc, nhánh, GitHub, quay về khi sửa hỏng
- [[10 Lịch sử nhánh]] — sơ đồ nhánh & commit (tự sinh)
- [[11 Làm việc với Godot, Obsidian, AI]] — sửa cái gì ở công cụ nào
- [[Yêu cầu cho AI]] — ghi việc muốn AI làm ở đây

## Bảng trạng thái hệ thống

| Hệ thống | Trạng thái | Ghi chú |
|---|---|---|
| [[Core]] | ✅ Chạy | EventBus, phím, App (menu ↔ trận), lưu game, cài đặt |
| [[Character System]] | ✅ Chạy | Chỉ số, máu, lướt, 3 lớp nhân vật |
| [[Combat System]] | ✅ Chạy | Hitbox/Hurtbox, sát thương, nguyên tố + phản ứng |
| [[Skill System]] | ✅ Chạy | 12 kỹ năng: chém, đạn, nổ vùng, sét chuỗi, bắn quạt |
| [[Enemy AI System]] | ✅ Chạy | Đuổi, bắn xa, lao tới, boss 3 pha |
| [[Status System]] | ✅ Chạy | Chậm, độc, choáng, bỏng, điện, đóng băng |
| [[Animation System]] | 🟡 Khung sẵn | Hỗ trợ 8 hướng; art tạm có idle/run/attack/hurt/death |
| [[Equipment System]] | ✅ Chạy | Cộng chỉ số, đổi hình ảnh, rơi đồ |
| [[Progression System]] | ✅ Chạy | EXP, lên cấp, chọn nâng cấp |
| [[Arena System]] | ✅ Chạy | 3 đấu trường, mở khoá theo chuỗi |
| [[VFX System]] | ✅ Chạy | Hạt, số sát thương, rung màn hình, hit-stop |
| [[UI]] | ✅ Chạy | Menu chính, HUD, thanh máu boss, tạm dừng, cài đặt, hội thoại |
| [[Pickup System]] | ✅ Chạy | Ngọc EXP, bình máu, rương |
| [[Audio System]] | ✅ Chạy | Âm thanh + nhạc (âm tạm) |
| [[Props System]] | ✅ Chạy | Thùng gỗ, thùng nổ, bẫy gai |
| [[NPC System]] | ✅ Chạy | Bà Đồng, Ẩn sĩ, hội thoại |

✅ chạy ổn · 🟡 có khung, cần mở rộng · ⬜ chưa làm
