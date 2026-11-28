---
tags: [game, do-hoa, pixel]
---
# 04 Quy chuẩn đồ hoạ pixel

Tổng hợp từ canvas *Tool tạo hình ảnh pixel* + thông số đang dùng trong code.

## Phong cách
- **HD Pixel Art pha Painterly**, góc nhìn **top-down 3/4**.
- Môi trường **dark fantasy**: nhiều chi tiết, tông tối.
- Hiệu ứng **rực rỡ, tương phản mạnh** với môi trường (trong game: hiệu ứng dùng vật liệu *unshaded* nên luôn sáng dù môi trường tối).
- Ánh sáng mềm, có chiều sâu (game dùng `CanvasModulate` + `PointLight2D`).
- Nhân vật nhỏ, rõ nét, **không chibi**.

## Độ phân giải
| Mục | Giá trị |
|---|---|
| Khung hình game (viewport) | **960 × 540** (toàn màn hình 1920×1080 = đúng ×2; chỉ phóng số nguyên, lọc Nearest) |
| Art từ gói `game_assets.zip` | **giữ nguyên pixel**: nhân vật/quái ô 192px (chân y=169), boss lớn = `sprite_scale` 2.0 (số nguyên). KHÔNG thu nhỏ (làm nhoè) |
| Phóng to | số nguyên ×2 (1280×720), ×3 (**1920×1080**) |
| Lọc ảnh | Nearest (giữ cạnh pixel sắc nét) |
| Ô sàn | 32 × 32 |

## Kích thước khung sprite
| Loại | Kích thước | Đang dùng |
|---|---|---|
| Nhân vật | **32 × 48** | warrior |
| Quái nhỏ | 24×24 – 32×32 | slime, venom_slime (24×24) |
| Quái thường | 32×40 – 40×48 | skeleton (32×40) |
| Quái tinh anh | 48×56 – 64×64 | bone_knight (48×56) |
| Boss cỡ vừa | 80×80 – 112×112 | — |
| Boss lớn | 128×128 – 192×192 | — |

**Gốc toạ độ = chân nhân vật.** Sprite được dịch lên (`sprite_offset`) để chân chạm gốc → sắp xếp trước/sau (y-sort) đúng.

## Animation
| Hành động | Tên | Số frame / hướng |
|---|---|---|
| Đứng yên (có nhịp thở) | `idle` | 4 |
| Chạy | `run` | 4–6 |
| Tấn công | `attack` | 6–8 / đòn |
| Bị đánh | `hurt` | 2–4 |
| Chết | `death` | 4–6 |

### 8 hướng — quy ước tên
Tên animation trong SpriteFrames: **`<hành_động>_<hướng>`**

```
   nw   n   ne
     ↖  ↑  ↗
   w ←  ●  → e
     ↙  ↓  ↘
   sw   s   se
```
Ví dụ: `run_se`, `attack_n`, `idle_w`.

> [!tip] Tiết kiệm công vẽ
> Chỉ cần vẽ **5 hướng** (e, se, s, ne, n). Thiếu `w/sw/nw` thì [[Animation System]] tự lật ngang hướng đối xứng.
> Thiếu hẳn hướng → dùng animation không hướng (`run`) và lật trái/phải.
> **Thêm art mới không cần sửa code** — chỉ cần đặt đúng tên animation.

## Đặt tên file
```
assets/sprites/<loại>/<tên>.png             ← sprite sheet
assets/sprites/<loại>/<tên>_frames.tres     ← SpriteFrames (animation)
```
Loại: `characters`, `enemies`, `vfx`, `shared`, `items`, `ui`. Ô nền: `assets/tiles/`.
Nền trong suốt (PNG), không khử răng cưa.

## Hiệu ứng kỹ năng — 4 giai đoạn
| Giai đoạn | Trường trong SkillData | Ví dụ |
|---|---|---|
| 1. Trước thi triển (tụ lực) | `cast_vfx` | vòng phép dưới chân |
| 2. Trong thi triển | `effect_scene` | mũi băng đang bay |
| 3. Khi va chạm | `impact_vfx` | nổ băng |
| 4. Kết thúc / tàn ảnh | `end_vfx` | băng vỡ trên sàn |

## Art tạm (placeholder)
Hiện tại art được **vẽ tự động** bởi `tools/generate_placeholder_art.gd` (code vẽ trong `tools/placeholder_art/`).
Sheet nhân vật/quái: **9 khung nằm ngang** = `idle×2, run×2, attack×2, hurt×1, death×2`. Tool ghi luôn `*_frames.tres`.
Khi có art thật: ghi đè PNG cùng tên, rồi sửa `*_frames.tres` (thêm animation/hướng) trong Godot.
