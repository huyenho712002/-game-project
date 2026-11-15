extends RefCounted
## Công cụ thông số: dựng 1 note Markdown (bảng 4 cột: Thông số | Giá trị | Giải thích | Mã)
## và đọc ngược lại các dòng có Mã. Mỗi mục bắt đầu bằng dấu %% res://... %% (Obsidian ẩn đi).

const Codec := preload("res://tools/stats_sync/value_codec.gd")
const HEADER := "| Thông số | Giá trị | Giải thích | Mã |"
const DIVIDER := "|---|---:|---|---|"
const GUIDE := "> [!info] Cách chỉnh\n> Sửa số ở cột **Giá trị** → lưu → bảo AI **\"áp dụng thông số\"**. Không sửa cột **Mã**.\n> Số thập phân dùng dấu chấm hoặc phẩy đều được (`0.5` = `0,5`). Dòng không có Mã chỉ để xem.\n> Note này do công cụ tự sinh từ `data/*.tres` — xem [[00 Cách chỉnh thông số]]."

var lines: PackedStringArray = []
var _defaults := {}


func _init(title: String, intro: String = "") -> void:
	lines.append_array(["---", "tags: [thong-so, tu-dong]", "---", "# " + title, "", GUIDE, ""])
	if intro != "":
		lines.append_array([intro, ""])


func text() -> String:
	return "\n".join(lines).strip_edges() + "\n"


func heading(level: int, title: String) -> void:
	lines.append_array(["#".repeat(level) + " " + title, ""])


func paragraph(s: String) -> void:
	lines.append_array([s, ""])


## Một mục gắn với file [param res]; [param rows] từ field()/modifiers()/info().
func section(level: int, title: String, res: Resource, rows: Array) -> void:
	heading(level, title)
	lines.append("%% " + res.resource_path + " %%")
	table(rows)


func table(rows: Array) -> void:
	lines.append_array([HEADER, DIVIDER])
	for row: Dictionary in rows:
		var code: String = "`%s`" % row.path if row.path != "" else ""
		lines.append("| %s | %s | %s | %s |" % [row.label, row.value, row.note, code])
	lines.append("")


## Dòng cho các thuộc tính theo [param spec]: mỗi phần tử [tên, nhãn, giải thích, luôn_hiện].
## Thuộc tính không "luôn hiện" chỉ hiện khi khác giá trị mặc định.
func fields(obj: Object, spec: Array, prefix: String = "") -> Array:
	var rows := []
	for entry: Array in spec:
		var prop: String = entry[0]
		if not Codec.has_prop(obj, prop):
			continue
		var value: Variant = obj.get(prop)
		if not entry[3] and Codec.same(value, _default_of(obj, prop)):
			continue
		var note: String = entry[2]
		var options := Codec.enum_options(obj, prop)
		if not options.is_empty():
			note = (note + " · " if note != "" else "") + "chọn: " + ", ".join(options)
		rows.append(row(entry[1], Codec.format(value), note, prefix + prop))
	return rows


## 3 dòng cho mỗi StatModifier trong mảng [param prop] (mặc định "modifiers").
func modifiers(obj: Object, stat_names: Dictionary, prefix: String = "", prop: String = "modifiers") -> Array:
	var rows := []
	var mods: Array = obj.get(prop)
	for i in mods.size():
		var mod: Object = mods[i]
		var p := "%s%s/%d/" % [prefix, prop, i]
		var stat_label: String = stat_names.get(mod.stat, mod.stat)
		rows.append(row("Chỉ số #%d" % (i + 1), Codec.format(mod.stat), stat_label + " · chọn: " + ", ".join(Codec.enum_options(mod, "stat")), p + "stat"))
		rows.append(row("#%d cộng thẳng" % (i + 1), Codec.format(mod.flat), "+5 = cộng 5 điểm", p + "flat"))
		rows.append(row("#%d cộng %%" % (i + 1), Codec.format(mod.percent), "0.2 = +20%, -0.4 = -40%", p + "percent"))
	return rows


func info(label: String, value: String) -> Dictionary:
	return row(label, Codec.escape(value), "*(chỉ xem)*", "")


static func row(label: String, value: String, note: String, path: String) -> Dictionary:
	return {"label": label, "value": value, "note": note, "path": path}


## Đọc note: trả về danh sách {"res", "path", "label", "value"} cho mọi dòng có Mã.
static func read_rows(note_text: String) -> Array:
	var rows := []
	var res_path := ""
	for raw in note_text.split("\n"):
		var s := raw.strip_edges()
		if s.begins_with("%%") and s.ends_with("%%") and s.length() > 4:
			var inner := s.substr(2, s.length() - 4).strip_edges()
			if inner.begins_with("res://"):
				res_path = inner
			continue
		if res_path == "" or not s.begins_with("|"):
			continue
		var cells := _cells(s)
		if cells.size() < 4:
			continue
		var code := cells[3].strip_edges()
		if code.length() < 3 or not code.begins_with("`") or not code.ends_with("`"):
			continue
		rows.append({"res": res_path, "path": code.substr(1, code.length() - 2), "label": cells[0].strip_edges(), "value": cells[1]})
	return rows


static func _cells(line: String) -> PackedStringArray:
	var parts := line.replace("\\|", "\u0001").split("|")
	var cells := PackedStringArray()
	for i in range(1, parts.size() - 1):
		cells.append(parts[i].replace("\u0001", "\\|"))
	return cells


func _default_of(obj: Object, prop: String) -> Variant:
	var script := obj.get_script() as Script
	if script == null:
		return null
	if not _defaults.has(script):
		_defaults[script] = script.new()
	return (_defaults[script] as Object).get(prop)
