extends RefCounted
## Công cụ thông số: đọc/ghi giá trị theo đường dẫn ("base_stats/max_hp", "waves/0/entries/1/count")
## và đổi giá trị <-> chữ trong note Obsidian. Không phải code game.

const TRUE_WORDS := ["có", "co", "yes", "true", "1", "bật", "x"]
const FALSE_WORDS := ["không", "khong", "no", "false", "0", "tắt", ""]


## Trả về {"owner": Object, "key": String, "value": Variant} hoặc {} nếu đường dẫn sai.
static func resolve(root: Object, path: String) -> Dictionary:
	var parts := path.split("/")
	var current: Variant = root
	for i in parts.size() - 1:
		current = _step(current, parts[i])
		if current == null:
			return {}
	var key := parts[parts.size() - 1]
	if not (current is Object) or not has_prop(current, key):
		return {}
	return {"owner": current, "key": key, "value": current.get(key)}


static func has_prop(obj: Object, prop: String) -> bool:
	for p in obj.get_property_list():
		if p.name == prop:
			return true
	return false


## Các lựa chọn của thuộc tính @export_enum (rỗng nếu không phải enum).
static func enum_options(obj: Object, prop: String) -> PackedStringArray:
	for p in obj.get_property_list():
		if p.name == prop and p.hint == PROPERTY_HINT_ENUM:
			return p.hint_string.split(",")
	return PackedStringArray()


static func format(v: Variant) -> String:
	match typeof(v):
		TYPE_FLOAT:
			if is_equal_approx(v, roundf(v)) and absf(v) < 1e9:
				return str(roundi(v))
			return String.num(v, 4)
		TYPE_INT:
			return str(v)
		TYPE_BOOL:
			return "có" if v else "không"
		TYPE_STRING, TYPE_STRING_NAME:
			return escape(str(v))
		TYPE_ARRAY, TYPE_PACKED_INT32_ARRAY, TYPE_PACKED_STRING_ARRAY:
			var parts: PackedStringArray = []
			for item: Variant in v:
				parts.append(str(item))
			return escape(", ".join(parts))
	return str(v)


## Đổi chữ trong note thành giá trị cùng kiểu với [param current].
## Trả về {"ok": bool, "value": Variant, "error": String}.
static func parse(text: String, current: Variant, options: PackedStringArray) -> Dictionary:
	var t := unescape(text).strip_edges()
	match typeof(current):
		TYPE_FLOAT:
			t = t.replace(",", ".")
			if not t.is_valid_float():
				return _fail("'%s' không phải số" % t)
			return _ok(t.to_float())
		TYPE_INT:
			if not t.is_valid_int():
				return _fail("'%s' không phải số nguyên" % t)
			return _ok(t.to_int())
		TYPE_BOOL:
			var low := t.to_lower()
			if low in TRUE_WORDS:
				return _ok(true)
			if low in FALSE_WORDS:
				return _ok(false)
			return _fail("'%s' phải là 'có' hoặc 'không'" % t)
		TYPE_STRING:
			if not options.is_empty() and not t in options:
				return _fail("'%s' phải là một trong: %s" % [t, ", ".join(options)])
			return _ok(t)
		TYPE_STRING_NAME:
			return _ok(StringName(t))
		TYPE_ARRAY:
			var arr: Array = (current as Array).duplicate()
			arr.clear()
			for piece in t.split(",", false):
				if not piece.strip_edges().is_valid_int():
					return _fail("'%s' phải là các số nguyên cách nhau dấu phẩy" % t)
				arr.append(piece.strip_edges().to_int())
			return _ok(arr)
		TYPE_PACKED_STRING_ARRAY:
			var lines := PackedStringArray()
			for piece in t.split(","):
				lines.append(piece.strip_edges())
			return _ok(lines)
	return _fail("kiểu dữ liệu này chưa sửa được qua note")


static func same(a: Variant, b: Variant) -> bool:
	if typeof(a) == TYPE_FLOAT and typeof(b) == TYPE_FLOAT:
		return is_equal_approx(a, b)
	return a == b


static func escape(s: String) -> String:
	return s.replace("|", "\\|").replace("\n", "<br>")


static func unescape(s: String) -> String:
	return s.replace("\\|", "|").replace("<br>", "\n")


static func _step(current: Variant, part: String) -> Variant:
	if current is Array:
		if not part.is_valid_int():
			return null
		var i := part.to_int()
		return current[i] if i >= 0 and i < current.size() else null
	if current is Object and has_prop(current, part):
		return current.get(part)
	return null


static func _ok(value: Variant) -> Dictionary:
	return {"ok": true, "value": value, "error": ""}


static func _fail(error: String) -> Dictionary:
	return {"ok": false, "value": null, "error": error}
