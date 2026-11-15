---
tags: [tinh-nang]
trang_thai: Xong
giai_doan: 5
he_thong: "[[Skill System]]"
nhanh: "tinh-nang/character-samurai"
commit: "96cdc5b"
---
# Lớp Samurai

## Mục tiêu
Lớp cận chiến thứ 4: đánh nhanh, chém mạnh dứt khoát, có vết cắt sau mỗi nhát. Có biến hình cường hoá để tạo khoảnh khắc "bùng nổ".

## Cách hoạt động
- **Hình dáng**: nón lá (kasa), kimono tối, quần hakama, đai trắng, katana dài + vỏ kiếm bên hông.
- **Đánh thường — Trảm (J)**: nhát chém mảnh, rất nhanh; trúng quái để lại **vết cắt** sáng loé rồi tắt.
- **Kỹ năng 1 — Kiếm khí (K)**: chém mạnh ra trước, phóng **lưỡi kiếm khí** hình trăng khuyết xuyên qua mọi quái.
  Lên cấp có thẻ **Kiếm khí tinh luyện** (tối đa 5 lần): mỗi lần lưỡi kiếm **dài và to hơn**, mạnh hơn.
- **Kỹ năng 2 — Thiểm ảnh trảm (L)**: lướt vụt qua kẻ địch (bất tử khi lướt), để lại **đường cắt** trên mặt đất; một nhịp sau đường cắt loé sáng, gây sát thương lớn cho mọi quái nằm trên đường. Hồi chiêu lâu.
- **Kỹ năng 3 — Thần võ (I)**: biến hình. Người nhuộm vàng, **hào quang thần thánh** toả quanh người, ánh sáng nhẹ phủ lên xung quanh, hạt sáng bay lên. Trong thời gian biến hình **mọi đòn và kỹ năng** mạnh hơn, nhanh hơn, **to hơn**.

## Con số
| | |
|---|---|
| Máu / Tốc chạy / Công / Giáp | 90 / 100 / 12 / 1 |
| Chí mạng | 12%, ×1.75 |
| Trảm | hồi 0.26s (theo tốc đánh), 3 + 0.9×công |
| Kiếm khí | hồi 3s, 14 + 1.6×công, bay 190px, xuyên mọi quái |
| Kiếm khí tinh luyện | mỗi lần +25% to, +25% tầm bay, +15% sát thương; tối đa 5 |
| Thiểm ảnh trảm | hồi 8s, 30 + 2.4×công, lướt 150px, nổ sau 0.22s |
| Thần võ | hồi 30s, kéo dài 10s: +50% công, +40% tốc đánh, +20% chí mạng, +20% tốc chạy, kỹ năng to hơn 40% |

Chỉnh số trong [[Thông số - Nhân vật]], [[Thông số - Kỹ năng]], [[Thông số - Lên cấp và nâng cấp]], [[Thông số - Nguyên tố và hiệu ứng]].

## Hệ thống liên quan
- [[Skill System]] (hiệu ứng mới: lướt chém, tự cường hoá; nâng cấp kỹ năng)
- [[Character System]] (chỉ số mới `skill_size`, lướt cưỡng bức)
- [[Progression System]] (thẻ nâng cấp gắn với kỹ năng, giới hạn số lần chọn)
- [[VFX System]] (vết cắt)

## Tiêu chí xong
- [x] Chọn được Samurai ở menu chính
- [x] 4 đòn hoạt động, có hiệu ứng riêng
- [x] Thẻ Kiếm khí tinh luyện chỉ hiện cho lớp có Kiếm khí, tối đa 5 lần
- [x] Smoke test với `--smoke-class=samurai` không lỗi
