extends SceneTree
## Công cụ: ép các lớp ảnh nền của 1 bản đồ về lưới pixel 2×2 + bảng màu giới hạn (xem PixelGrid).
## Không phải code game. import_game_assets.gd tự gọi bước này khi nhập zip; chạy tay khi muốn đổi số màu:
##   Godot --headless --path . -s res://tools/art_import/pixelate_backdrop.gd -- assets/maps/norse_ruins [số_màu=32]
##   Godot --headless --path . --import
## Bỏ qua ảnh *_glow_* (mặt nạ ánh sáng cho shader, đã là khối phẳng).


func _initialize() -> void:
	var args := OS.get_cmdline_user_args()
	if args.is_empty():
		print("[PIXEL] Thiếu thư mục. Vd: -- assets/maps/norse_ruins 32")
		quit(1)
		return
	var dir := "res://" + args[0].trim_prefix("res://").trim_suffix("/") + "/"
	var colors := int(args[1]) if args.size() > 1 else 32
	for file in DirAccess.get_files_at(dir):
		if not file.ends_with(".png") or file.contains("_glow"):
			continue
		var path := ProjectSettings.globalize_path(dir + file)
		var img := Image.load_from_file(path)
		PixelGrid.snap(img, 2, colors).save_png(path)
		print("[PIXEL] %s → lưới 2×2, %d màu" % [file, colors])
	quit()
