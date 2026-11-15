---
tags: [game, quy-tac]
---
# 01 Quy tắc dự án

> [!important] Vì sao cần quy tắc?
> Khi nhờ AI sửa game nhiều lần, AI dễ "quên bài": viết trùng chức năng, sửa nhầm hệ thống khác, ghi đè code cũ.
> Bộ quy tắc này (bản đầy đủ cho AI nằm ở file `CLAUDE.md` trong project) giữ cho mọi thay đổi **nằm đúng chỗ**.

## 1. Mỗi hệ thống một ngăn kéo
- Code của hệ thống X chỉ nằm trong `systems/x/`.
- Sửa chức năng nào → chỉ mở ngăn kéo đó. Muốn đụng ngăn khác → AI phải báo trước.
- Xem danh sách ngăn kéo: [[03 Cấu trúc thư mục]].

## 0. Tài liệu chia 3 tầng
| Tầng | Ai viết | Nội dung |
|---|---|---|
| `Thiết kế/` | Bạn | Game **nên** thế nào — lời người chơi, không code |
| `Tính năng/` | Bạn tạo, AI cập nhật | Mỗi việc 1 phiếu: Ý tưởng → Sẵn sàng → Đang làm → Xong |
| `Hệ thống/` | AI | Code **đang** thế nào — file, API, tín hiệu |

Con số cân bằng **cuối cùng** nằm trong `data/*.tres` (code là sự thật). Sửa số trong note thiết kế → AI cập nhật data cho khớp.

## 2. Hệ thống nói chuyện qua "loa phát thanh" EventBus
- Ví dụ: quái chết → phát `enemy_died` → rơi ngọc EXP, VFX nổ hạt, phát âm thanh. Quái **không biết** các hệ thống đó tồn tại.
- Nhờ vậy sửa/xoá một hệ thống không làm vỡ hệ thống khác.
- Danh sách tín hiệu: [[02 Kiến trúc tổng thể#EventBus]].

## 3. Nội dung là dữ liệu, không phải code
- Máu quái, sát thương kỹ năng, số quái mỗi đợt... nằm trong `data/*.tres` (mở bằng Inspector của Godot).
- Cân bằng game = sửa số trong data, **không** sửa script. Xem [[05 Thêm nội dung bằng dữ liệu]].

## 4. Một nơi duy nhất cho mỗi việc
| Việc | Chỉ được làm ở |
|---|---|
| Tính sát thương cuối | `DamageCalculator` |
| Tạm dừng game | `core/game/game.gd` |
| Khai báo phím | `core/game_input.gd` |
| Tên chỉ số | `StatIds` |
| Layer va chạm | `PhysicsLayers` |
| Tên group | `Groups` |
| Sinh hiệu ứng hình ảnh | `VfxSpawner` (qua `EventBus.vfx_requested`) |

## 5. Quy ước code
- GDScript có kiểu (`var hp: float`). File `snake_case.gd`, lớp `PascalCase`.
- Đầu mỗi script có dòng `##` mô tả nhiệm vụ. Script > ~200 dòng → tách.
- Hàm bắt đầu bằng `_` là nội bộ — hệ thống khác không được gọi.
- Không đổi tên file / class / signal khi chưa được yêu cầu.

## 6. Mỗi lần thay đổi phải
1. Đọc note hệ thống liên quan trong `docs/Hệ thống/`.
2. Sửa.
3. Chạy kiểm tra tự động (smoke test) — xem [[08 Hướng dẫn chạy thử#Kiểm tra tự động]].
4. Cập nhật note hệ thống + ghi [[07 Nhật ký thay đổi]].

## 7. Cách ra lệnh cho AI hiệu quả
- Nói rõ **hệ thống** + **kết quả mong muốn**: "Trong Skill System, thêm kỹ năng lửa nổ vùng, gây bỏng 3 giây".
- Một yêu cầu = một việc. Việc lớn → nhờ AI lập kế hoạch trước.
- Sau khi AI làm xong: chạy thử, mở [[07 Nhật ký thay đổi]] xem AI đã ghi gì.
