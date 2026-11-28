extends Node
## Công cụ đồng bộ thông số giữa Obsidian (docs/Thông số/*.md) và dữ liệu game (data/*.tres). Không phải code game.
## Chạy: Godot --headless --path . res://tools/stats_sync/stats_sync.tscn -- <lệnh>
##   --check   chỉ liệt kê chỗ note khác dữ liệu (không ghi gì).
##   --import  ghi các Giá trị đã sửa trong note vào .tres, rồi sinh lại note. Có lỗi → không ghi gì.
##   --export  sinh lại note từ .tres. Bỏ qua note đang có sửa chưa áp dụng (git chưa commit + khác dữ liệu),
##             trừ khi thêm --force.

const Pages := preload("res://tools/stats_sync/stat_pages.gd")
const Page := preload("res://tools/stats_sync/note_page.gd")
const Codec := preload("res://tools/stats_sync/value_codec.gd")
const NOTES_DIR := "res://docs/Thông số"
const PREFIX := "Thông số - "


func _ready() -> void:
	var args := OS.get_cmdline_user_args()
	var code := 0
	if "--import" in args:
		code = _import()
	elif "--export" in args:
		code = _export("--force" in args)
	elif "--check" in args:
		code = _check()
	else:
		print("[STATS] Thiếu lệnh: --check | --import | --export [--force]")
		code = 1
	get_tree().quit(code)


func _check() -> int:
	var diff := _collect("")
	_print_diff(diff)
	if diff.changes.is_empty() and diff.errors.is_empty():
		print("[STATS] Note và dữ liệu khớp nhau.")
		return 0
	return 1


## Dùng từ trong game (tools/live_tuning): áp dụng note vào dữ liệu đang chạy + ghi .tres.
## Trả về {"changes": PackedStringArray "Nơi: cũ → mới", "errors": PackedStringArray}. Có lỗi → không ghi gì.
func import_notes() -> Dictionary:
	var diff := _collect("")
	var result := {"changes": PackedStringArray(), "errors": PackedStringArray(diff.errors)}
	if diff.changes.is_empty() or not diff.errors.is_empty():
		return result
	for c: Dictionary in diff.changes:
		result.changes.append("%s (%s): %s → %s" % [c.where, String(c.res).get_file().get_basename(), Codec.format(c.old), Codec.format(c.new)])
	if _import() != 0:
		result.errors.append("Không lưu được dữ liệu (xem Output của Godot).")
	return result


func _import() -> int:
	var diff := _collect("")
	_print_diff(diff)
	if not diff.errors.is_empty():
		print("[STATS] Có lỗi — chưa ghi gì. Sửa lại note rồi chạy lại.")
		return 1
	var to_save := {}
	for c: Dictionary in diff.changes:
		(c.owner as Object).set(c.key, c.new)
		to_save[c.res] = load(c.res)
	for path: String in to_save:
		var err := ResourceSaver.save(to_save[path], path)
		if err != OK:
			printerr("[STATS] Không lưu được %s (lỗi %d)" % [path, err])
			return 1
	print("[STATS] Đã áp dụng %d thay đổi vào %d file." % [diff.changes.size(), to_save.size()])
	return _export(true)


func _export(force: bool) -> int:
	DirAccess.make_dir_recursive_absolute(NOTES_DIR)
	var written := 0
	var skipped := 0
	var pages := Pages.new().build_all()
	for note_name: String in pages:
		var path := NOTES_DIR.path_join(note_name + ".md")
		var text: String = pages[note_name]
		if FileAccess.file_exists(path):
			if FileAccess.get_file_as_string(path) == text:
				continue
			if not force and _has_pending_edits(path):
				print("[STATS] BỎ QUA '%s': có giá trị sửa tay chưa áp dụng (chạy --import trước, hoặc --force để ghi đè)." % note_name)
				skipped += 1
				continue
		var f := FileAccess.open(path, FileAccess.WRITE)
		f.store_string(text)
		f.close()
		written += 1
	print("[STATS] Đã sinh lại %d note, bỏ qua %d." % [written, skipped])
	return 1 if skipped > 0 else 0


## Note khác dữ liệu VÀ đang có thay đổi chưa commit trong git → nhiều khả năng người dùng vừa sửa.
func _has_pending_edits(path: String) -> bool:
	var diff := _collect(path.get_file())
	if diff.changes.is_empty() and diff.errors.is_empty():
		return false
	var out: Array = []
	OS.execute("git", ["status", "--porcelain", "--", ProjectSettings.globalize_path(path)], out)
	return out.is_empty() or str(out[0]).strip_edges() != ""


## So sánh mọi note (hoặc chỉ [param only_file]) với dữ liệu.
## Trả về {"changes": [{res, owner, key, old, new, where}], "errors": [String]}.
func _collect(only_file: String) -> Dictionary:
	var changes := []
	var errors := []
	for file in DirAccess.get_files_at(NOTES_DIR):
		if not file.begins_with(PREFIX) or not file.ends_with(".md"):
			continue
		if only_file != "" and file != only_file:
			continue
		for row: Dictionary in Page.read_rows(FileAccess.get_file_as_string(NOTES_DIR.path_join(file))):
			var where := "%s › %s" % [file.get_basename().trim_prefix(PREFIX), row.label]
			if not ResourceLoader.exists(row.res):
				errors.append("%s: không thấy file %s" % [where, row.res])
				continue
			var target := Codec.resolve(load(row.res), row.path)
			if target.is_empty():
				errors.append("%s: Mã `%s` không còn đúng" % [where, row.path])
				continue
			var parsed := Codec.parse(row.value, target.value, Codec.enum_options(target.owner, target.key))
			if not parsed.ok:
				errors.append("%s: %s" % [where, parsed.error])
			elif not Codec.same(parsed.value, target.value):
				changes.append({"res": row.res, "owner": target.owner, "key": target.key,
					"old": target.value, "new": parsed.value, "where": where})
	return {"changes": changes, "errors": errors}


func _print_diff(diff: Dictionary) -> void:
	for c: Dictionary in diff.changes:
		print("[STATS] ĐỔI  %s: %s → %s" % [c.where, Codec.format(c.old), Codec.format(c.new)])
	for e: String in diff.errors:
		print("[STATS] LỖI  " + e)
