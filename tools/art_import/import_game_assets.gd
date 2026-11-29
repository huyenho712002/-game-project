extends SceneTree
## Công cụ: nhập gói art "game_assets.zip" (tải về từ tool tạo asset) vào đúng chỗ trong project.
## Không phải code game. Chạy lại mỗi khi tải bản zip mới (ghi đè ảnh cũ cùng tên):
##   Godot --headless --path . -s res://tools/art_import/import_game_assets.gd -- "D:/Project Game/game_assets.zip"
##   Godot --headless --path . --import
##
## Gói zip               →  project
##   backgrounds/<map>/    →  assets/maps/<map>/            (ảnh lớp ép về lưới pixel 2×2 + 32 màu; scene <map>.tscn của game giữ nguyên)
##   characters/<tên>/     →  assets/sprites/characters/<tên>/
##   monsters/<tên>/       →  assets/sprites/enemies/<tên>/  (animation walk_* đổi tên thành run_* cho AnimationComponent)
##   items/*.png           →  assets/sprites/items/norse/    (icon 48×48)
##   props/                →  assets/props/norse/
## SpriteFrames: đường dẫn res:// sửa theo chỗ mới; tên hướng S/SE/E... → s/se/e... (quy ước Direction8 của game).

const ROOT := "game_assets/"
## Bỏ qua: scene xem thử, camera xem thử, script sét + shader nền (game có bản riêng, giữ màu nhuộm), JSON tham khảo.
const SKIP_SUFFIX := ["preview.gd", "preview.tscn", "preview_camera.gd", "lightning.gd", "ambient.gdshader", ".json", "items_atlas.png", "README.md"]

var _dir_name := RegEx.new()


func _initialize() -> void:
	var args := OS.get_cmdline_user_args()
	if args.is_empty():
		print("[ASSET] Thiếu đường dẫn zip. Vd: -- \"D:/Project Game/game_assets.zip\"")
		quit(1)
		return
	_dir_name.compile("&\"(\\w+?)_(SE|SW|NE|NW|S|E|N|W)\"")
	var zip := ZIPReader.new()
	if zip.open(args[0]) != OK:
		print("[ASSET] Không mở được %s" % args[0])
		quit(1)
		return
	var count := 0
	for path in zip.get_files():
		if not path.begins_with(ROOT) or path.ends_with("/") or _skipped(path):
			continue
		var target := _target(path.trim_prefix(ROOT))
		if target == "":
			continue
		var data := zip.read_file(path)
		if path.ends_with(".tres") or path.ends_with(".tscn"):
			data = _rewrite(data.get_string_from_utf8(), path.trim_prefix(ROOT)).to_utf8_buffer()
		elif path.ends_with(".png") and (path.contains("/monsters/") or path.contains("/characters/")):
			data = _clean_fringe(data)
		elif path.ends_with(".png") and path.contains("/backgrounds/") and not path.contains("_glow"):
			data = _pixel_grid(data)
		DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path(target.get_base_dir()))
		var f := FileAccess.open(ProjectSettings.globalize_path(target), FileAccess.WRITE)
		f.store_buffer(data)
		f.close()
		count += 1
	zip.close()
	print("[ASSET] Đã chép %d file. Chạy tiếp: Godot --headless --path . --import" % count)
	quit()


func _skipped(path: String) -> bool:
	for suffix: String in SKIP_SUFFIX:
		if path.ends_with(suffix):
			return true
	return false


## Đường dẫn trong zip (bỏ "game_assets/") → res:// trong project. "" = bỏ qua.
func _target(rel: String) -> String:
	var parts := rel.split("/")
	match parts[0]:
		"backgrounds":
			if rel.ends_with(".tscn"):
				return ""  # scene nền của game (assets/maps/<map>/<map>.tscn) có thêm đèn, vignette, parallax theo camera
			return "res://assets/maps/" + "/".join(parts.slice(1))
		"characters":
			return "res://assets/sprites/characters/" + "/".join(parts.slice(1))
		"monsters":
			return "res://assets/sprites/enemies/" + "/".join(parts.slice(1))
		"items":
			return "res://assets/sprites/items/norse/" + "/".join(parts.slice(1))
		"props":
			return "res://assets/props/norse/" + "/".join(parts.slice(1))
	return ""


## Xoá pixel viền còn sót màu nền tách (hồng magenta / xanh lá) ở mép hình — chấm lấm tấm quanh nhân vật.
## Tranh nền vẽ mềm → đúng lưới pixel 2×2 + 32 màu (PixelGrid), cùng cỡ pixel với nhân vật phóng ×2.
func _pixel_grid(png: PackedByteArray) -> PackedByteArray:
	var img := Image.new()
	if img.load_png_from_buffer(png) != OK:
		return png
	return PixelGrid.snap(img, 2, 32).save_png_to_buffer()


func _clean_fringe(png: PackedByteArray) -> PackedByteArray:
	var img := Image.new()
	if img.load_png_from_buffer(png) != OK:
		return png
	img.convert(Image.FORMAT_RGBA8)
	var w := img.get_width()
	var h := img.get_height()
	var removed := 0
	for pass_i in 2:
		var clear: Array[Vector2i] = []
		for y in range(1, h - 1):
			for x in range(1, w - 1):
				var c := img.get_pixel(x, y)
				if c.a < 0.5:
					continue
				var edge := img.get_pixel(x + 1, y).a < 0.5 or img.get_pixel(x - 1, y).a < 0.5 					or img.get_pixel(x, y + 1).a < 0.5 or img.get_pixel(x, y - 1).a < 0.5
				if not edge:
					continue
				var magenta := c.r > 0.45 and c.b > 0.35 and c.g < 0.75 * minf(c.r, c.b)
				var green := c.g > 0.4 and c.g > 1.5 * c.r and c.g > 1.3 * c.b
				if magenta or green:
					clear.append(Vector2i(x, y))
		for p in clear:
			img.set_pixelv(p, Color(0, 0, 0, 0))
		removed += clear.size()
	if removed > 0:
		print("[ASSET]   bỏ %d pixel viền lem màu" % removed)
	return img.save_png_to_buffer()


## Sửa đường dẫn res:// + tên animation trong .tres/.tscn.
func _rewrite(text: String, rel: String) -> String:
	text = text.replace("res://characters/", "res://assets/sprites/characters/")
	text = text.replace("res://monsters/", "res://assets/sprites/enemies/")
	text = text.replace("res://items/", "res://assets/sprites/items/norse/")
	text = text.replace("res://props/", "res://assets/props/norse/")
	text = text.replace("res://backgrounds/", "res://assets/maps/")
	if rel.ends_with("_frames.tres"):
		var out := ""
		var last := 0
		for m in _dir_name.search_all(text):
			var action := m.get_string(1)
			if rel.begins_with("monsters/") and action == "walk":
				action = "run"
			out += text.substr(last, m.get_start() - last) + "&\"%s_%s\"" % [action, m.get_string(2).to_lower()]
			last = m.get_end()
		text = out + text.substr(last)
	return text
