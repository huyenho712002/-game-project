# CLAUDE.md — Quy tắc bắt buộc cho AI làm việc trên project này

Game: **pixel art action RPG đấu trường**, top-down 3/4, 8 hướng, dark fantasy. Godot **4.7**, GDScript.
Người dùng là người mới: giải thích bằng tiếng Việt, ngắn gọn, không giả định họ biết thuật ngữ Godot.

## 1. ĐỌC TRƯỚC KHI SỬA (bắt buộc)

1. `docs/02 Kiến trúc tổng thể.md` — các tầng, EventBus, luật phụ thuộc.
2. `docs/01 Quy tắc dự án.md` — quy ước code.
3. `docs/Hệ thống/<Hệ thống liên quan>.md` — API, file, trạng thái của hệ thống sắp sửa.
4. Làm theo phiếu → đọc `docs/Tính năng/<phiếu>.md` + note thiết kế liên quan trong `docs/Thiết kế/`.

Tài liệu 3 tầng: `Thiết kế/` (người dùng viết — game *nên* thế nào; AI chỉ sửa khi được yêu cầu), `Tính năng/` (phiếu việc — AI cập nhật trạng thái), `Hệ thống/` (AI viết — code *đang* thế nào).

Không đoán. Nếu tài liệu và code mâu thuẫn: **code là sự thật**, sửa tài liệu cho khớp và báo người dùng.

## 2. LUẬT KIẾN TRÚC (không được phá)

- Mỗi hệ thống nằm trong `systems/<tên>/`. Chỉ sửa file của hệ thống đang làm. Cần đụng hệ thống khác → nói rõ với người dùng trước.
- Hệ thống nói chuyện qua **`EventBus`** (core/event_bus.gd) hoặc qua **API công khai của component** (hàm không có dấu `_`). Không gọi hàm `_private` của hệ thống khác, không truy cập node con của entity khác bằng đường dẫn.
- **UI chỉ nghe EventBus**, không tham chiếu Player/Enemy/System. Được đọc tiện ích static trong core (`GameInput`, `GameSettings`, `SaveGame`) và dữ liệu (`GameCatalog`).
- **Nội dung game là dữ liệu** (`data/*.tres`): chỉ số, kỹ năng, quái, đợt quái, nâng cấp. Không hard-code con số cân bằng trong script.
- Chỉ `core/game/game.gd` được đổi `get_tree().paused`.
- Chỉ `DamageCalculator` tính sát thương cuối cùng.
- Layer va chạm: dùng `PhysicsLayers`, tên chỉ số: `StatIds`, group: `Groups`, phím: `GameInput`. Không viết số/chuỗi trực tiếp.
- Không thêm autoload mới khi chưa hỏi người dùng.

## 3. QUY ƯỚC CODE

- GDScript có kiểu tĩnh (`var x: int`, `-> void`). Tên file/thư mục `snake_case`, `class_name` PascalCase.
- Mỗi script mở đầu bằng `##` mô tả nhiệm vụ. Một script = một nhiệm vụ; quá ~200 dòng thì tách.
- Không đổi tên/di chuyển file, `class_name`, signal hay hàm công khai nếu người dùng không yêu cầu — nếu bắt buộc thì tìm & sửa mọi chỗ tham chiếu (`.gd`, `.tscn`, `.tres`).
- Không sửa tay: `.godot/`, `*.uid`, `*.import`.
- Scene `.tscn` viết tay phải đúng format Godot 4 (`[gd_scene format=3]`). Ưu tiên tạo node trong script nếu scene phức tạp.

## 4. QUY TRÌNH MỖI LẦN THAY ĐỔI

0. `git status` — nếu còn thay đổi chưa commit từ trước, hỏi người dùng có commit lại thành mốc trước khi làm không. KHÔNG bắt đầu sửa trên nền chưa có mốc.
   - Thay đổi đó thường là **người dùng tự sửa** (Godot editor, Obsidian). Đọc `git diff`, tóm tắt bằng lời cho họ, hỏi commit thành mốc `[Người dùng] mô tả`, rồi chạy import + smoke test (bước 3) để kiểm tra.
   - Người dùng sửa con số trong note (`docs/Thiết kế/`, `docs/Hệ thống/`) → cập nhật `data/*.tres` cho khớp (dữ liệu là sự thật).
   - **Thông số** (`docs/Thông số/*.md`, tự sinh): chạy `stats_sync --check` (mục 5). Có khác biệt → note bị sửa trong git = người dùng sửa note → `--import`; `.tres` bị sửa (Godot/VS Code) → `--export`. Người dùng nói *"áp dụng thông số"* → `--import` → smoke test → commit `[Thông số] ...`.
   - Người dùng nói *"làm yêu cầu trong Obsidian"* → đọc `docs/Yêu cầu cho AI.md`, làm từng mục `- [ ]`, xong đánh `- [x]` + ghi mã commit.
   - Người dùng nói *"làm phiếu <tên>"* → đọc `docs/Tính năng/<tên>.md`, đặt `trang_thai: Đang làm` + `nhanh`, làm xong đặt `trang_thai: Xong` + `commit`. Phiếu thiếu thông tin (Mục tiêu / Cách hoạt động / Con số) → hỏi lại trước khi làm.
   - Tính năng mới người dùng nói miệng → tạo phiếu trong `docs/Tính năng/` (theo `docs/Mẫu/Phiếu tính năng.md`) rồi mới làm.
   - Thay đổi lớn (tính năng, nhiều file) → tạo nhánh trước: `git switch -c tinh-nang/<he-thong>-<mo-ta>` (chữ không dấu, gạch nối). Sửa nhỏ / chỉ tài liệu được commit thẳng `main`.
1. Đọc tài liệu (mục 1) → nói ngắn cho người dùng sẽ sửa gì, ở hệ thống nào.
2. Sửa code / dữ liệu.
3. Kiểm tra (chạy trong thư mục project):
   ```
   D:\Tools\Godot\Godot_v4.7.2-stable_win64.exe --headless --path . --import
   D:\Tools\Godot\Godot_v4.7.2-stable_win64.exe --headless --path . -- --smoke-test
   ```
   Smoke test phải in dòng `[SMOKE] ...` và không có `SCRIPT ERROR` / `ERROR`.
   Muốn xem hình: bỏ `--headless`, thêm `--smoke-screenshot=<đường_dẫn.png>`.
4. **Cập nhật tài liệu**: đã sửa `data/*.tres` hoặc thêm thuộc tính dữ liệu → `stats_sync --export` (thuộc tính mới: thêm nhãn vào `tools/stats_sync/field_specs.gd`). Note của hệ thống đã sửa (API/file/trạng thái) + thêm 1 dòng vào `docs/07 Nhật ký thay đổi.md` (ngày, hệ thống, nội dung, file).
5. Smoke test qua → **commit** (1 thay đổi = 1 commit), message tiếng Việt dạng `[Hệ thống] mô tả ngắn`, ví dụ `[Skill] Thêm kỹ năng Hoả cầu`.
6. Đang ở nhánh tính năng và tính năng đã xong → `git switch main` → `git merge --no-ff <nhánh>` (giữ hình nhánh trong sơ đồ) → smoke test lại → `git push origin main <nhánh>`.
7. Báo người dùng: đã làm gì, đã kiểm tra thế nào, mã commit, nhánh, đã push chưa, còn gì chưa xong.

### Git — luật an toàn
- Không bao giờ: `git push --force`, `git reset --hard`, `git clean`, xoá nhánh, sửa lịch sử — trừ khi người dùng yêu cầu rõ ràng.
- Quay về code cũ: dùng `git revert <commit>` (tạo commit đảo ngược, không mất lịch sử). Hướng dẫn cho người dùng: `docs/09 Git - quay về code cũ.md`.
- Push lên GitHub (`origin`, repo private): **sau mỗi lần merge vào `main`** và sau commit thẳng trên `main` (người dùng cho phép 2026-11-15). Push nhánh phụ khi người dùng yêu cầu.
- Hook `tools/git_hooks/` (bật bằng `git config core.hooksPath tools/git_hooks`) tự sinh `docs/10 Lịch sử nhánh.md` — file này bị `.gitignore`, không sửa tay.

## 5. CÔNG CỤ

- Godot: `D:\Tools\Godot\Godot_v4.7.2-stable_win64.exe`. Main scene: `core/app/app.tscn` (App: menu ↔ trận).
- Smoke test thêm tham số: `--smoke-class=mage --smoke-arena=arena_03 --smoke-wave=3 --smoke-god --smoke-seconds=120`; ảnh menu (không headless): `--smoke-menu-shot=<png>`. Đụng tới boss / lớp / đấu trường → chạy đúng tham số đó.
- Thông số Obsidian ↔ data: `Godot --headless --path . res://tools/stats_sync/stats_sync.tscn -- --check | --import | --export [--force]`. Import có lỗi → không ghi gì. Export bỏ qua note có sửa tay chưa áp dụng (trừ `--force`). Người dùng tự chạy được: `tools/stats_sync/ap_dung_thong_so.bat`.
- Art thật Bắc Âu: `tools/art_import/import_game_assets.gd -- <zip>` (gói game_assets.zip → assets/), `tools/art_import/norse_ui.gd` (vẽ bộ khung UI + font). Khung hình 960×540, KHÔNG thu nhỏ art pixel.
- Art/âm tạm: `tools/generate_placeholder_art.gd`, `tools/generate_placeholder_sfx.gd` — KHÔNG chạy lại khi đã có art/âm thật (ghi đè).
- MCP server `godot` (khai báo trong `.mcp.json`, cần Node.js): chạy/dừng project, đọc debug output, tạo scene/node.
- Godot editor có thể đang mở: sửa `.tscn`/`.tres` xong nhắc người dùng chọn **Reload** trong Godot; đừng sửa file mà họ đang sửa dở chưa lưu.
- Tài liệu = vault Obsidian (`D:\Project Game`), thư mục `docs/` (Godot bỏ qua nhờ `docs/.gdignore`).
