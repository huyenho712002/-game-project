extends RefCounted
## Bộ công cụ vẽ pixel dùng chung cho tools/generate_placeholder_art.gd.
## Toàn bộ là hàm static: Painter.rect(img, ...), Painter.save(img, "sprites/x.png") ...

const OUTLINE := Color("140d1c")


static func new_image(size: Vector2i) -> Image:
	return Image.create_empty(size.x, size.y, false, Image.FORMAT_RGBA8)


static func rect(img: Image, x: int, y: int, w: int, h: int, color: Color) -> void:
	var r := Rect2i(x, y, w, h).intersection(Rect2i(Vector2i.ZERO, img.get_size()))
	if r.has_area():
		img.fill_rect(r, color)


static func ellipse(img: Image, cx: int, cy: int, rx: int, ry: int, color: Color) -> void:
	for y in range(cy - ry, cy + ry + 1):
		for x in range(cx - rx, cx + rx + 1):
			if x < 0 or y < 0 or x >= img.get_width() or y >= img.get_height():
				continue
			var nx := (x - cx) / (rx + 0.5)
			var ny := (y - cy) / (ry + 0.5)
			if nx * nx + ny * ny <= 1.0:
				img.set_pixel(x, y, color)


static func line(img: Image, from: Vector2i, to: Vector2i, color: Color, width: int = 1) -> void:
	var steps := maxi(absi(to.x - from.x), absi(to.y - from.y))
	for i in steps + 1:
		var t := 0.0 if steps == 0 else float(i) / steps
		var p := Vector2(from).lerp(Vector2(to), t).round()
		rect(img, int(p.x) - width / 2, int(p.y) - width / 2, width, width, color)


## Vòng tròn rỗng (độ dày [param thickness]).
static func ring(img: Image, cx: int, cy: int, radius: float, thickness: float, color: Color) -> void:
	for y in img.get_height():
		for x in img.get_width():
			var d := Vector2(x - cx, y - cy).length()
			if absf(d - radius) <= thickness * 0.5:
				img.set_pixel(x, y, color)


## Viền 1px quanh các pixel không trong suốt.
static func outline(img: Image, color: Color = OUTLINE) -> void:
	var src := img.duplicate() as Image
	for y in img.get_height():
		for x in img.get_width():
			if src.get_pixel(x, y).a > 0.0:
				continue
			for offset: Vector2i in [Vector2i.LEFT, Vector2i.RIGHT, Vector2i.UP, Vector2i.DOWN]:
				var n := Vector2i(x, y) + offset
				if n.x >= 0 and n.y >= 0 and n.x < img.get_width() and n.y < img.get_height() and src.get_pixel(n.x, n.y).a > 0.5:
					img.set_pixel(x, y, color)
					break


## Ghép nhiều khung cùng cỡ thành 1 sheet nằm ngang.
static func sheet(frames: Array[Image]) -> Image:
	var size := frames[0].get_size()
	var img := new_image(Vector2i(size.x * frames.size(), size.y))
	for i in frames.size():
		img.blit_rect(frames[i], Rect2i(Vector2i.ZERO, size), Vector2i(size.x * i, 0))
	return img


static func save(img: Image, relative_path: String) -> void:
	var path := "res://assets/" + relative_path
	DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path(path.get_base_dir()))
	var err := img.save_png(path)
	if err != OK:
		push_error("Không lưu được %s (lỗi %d)" % [path, err])


## Ghi file SpriteFrames (.tres) cắt từ sheet nằm ngang.
## anims: [{ "name": "idle", "frames": [0, 1], "fps": 3.0, "loop": true }, ...]
static func write_sprite_frames(sheet_path: String, frame_size: Vector2i, anims: Array, out_path: String) -> void:
	var used := {}
	for anim: Dictionary in anims:
		for f: int in anim["frames"]:
			used[f] = true
	var indices: Array = used.keys()
	indices.sort()
	var text := "[gd_resource type=\"SpriteFrames\" format=3]\n\n"
	text += "[ext_resource type=\"Texture2D\" path=\"res://assets/%s\" id=\"1\"]\n\n" % sheet_path
	for f: int in indices:
		text += "[sub_resource type=\"AtlasTexture\" id=\"frame_%d\"]\natlas = ExtResource(\"1\")\nregion = Rect2(%d, 0, %d, %d)\n\n" % [f, f * frame_size.x, frame_size.x, frame_size.y]
	var parts: PackedStringArray = []
	for anim: Dictionary in anims:
		var frame_parts: PackedStringArray = []
		for f: int in anim["frames"]:
			frame_parts.append("{\"duration\": 1.0, \"texture\": SubResource(\"frame_%d\")}" % f)
		parts.append("{\n\"frames\": [%s],\n\"loop\": %s,\n\"name\": &\"%s\",\n\"speed\": %.1f\n}" % [
			", ".join(frame_parts), "true" if anim["loop"] else "false", anim["name"], anim["fps"]])
	text += "[resource]\nanimations = [%s]\n" % ", ".join(parts)
	var path := "res://assets/" + out_path
	var file := FileAccess.open(path, FileAccess.WRITE)
	if file == null:
		push_error("Không ghi được %s" % path)
		return
	file.store_string(text)
