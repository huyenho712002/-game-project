extends RefCounted
## Công cụ thông số: dựng toàn bộ note "Thông số - ..." từ data/*.tres.
## build_all() -> {tên note: nội dung}. Thêm loại dữ liệu mới → thêm 1 hàm _page_x ở đây.

const Page := preload("res://tools/stats_sync/note_page.gd")
const F := preload("res://tools/stats_sync/field_specs.gd")
const TIER_ORDER := ["small", "normal", "elite", "mini_boss", "boss"]

var _catalog: GameCatalog = load("res://data/catalog.tres")


func build_all() -> Dictionary:
	return {
		"Thông số - Nhân vật": _page_characters(),
		"Thông số - Kỹ năng": _page_skills(),
		"Thông số - Quái": _page_enemies(),
		"Thông số - Đấu trường": _page_arenas(),
		"Thông số - Lên cấp và nâng cấp": _page_progression(),
		"Thông số - Trang bị": _page_equipment(),
		"Thông số - Nguyên tố và hiệu ứng": _page_elements(),
		"Thông số - Khác": _page_misc(),
	}


func _page_characters() -> String:
	var p := Page.new("Thông số - Nhân vật", "3 lớp nhân vật người chơi. Kỹ năng của từng lớp: [[Thông số - Kỹ năng]].")
	for c: CharacterData in _catalog.characters:
		var rows := p.fields(c, F.CHARACTER.slice(0, 1))
		rows += p.fields(c.base_stats, F.STATS, "base_stats/")
		rows += p.fields(c, F.CHARACTER.slice(1))
		rows.append(p.info("Đánh thường (J)", _name(c.basic_attack)))
		rows.append(p.info("Kỹ năng (K / L / I)", _names(c.skills)))
		rows.append(p.info("Trang bị khởi đầu", _names(c.starting_equipment)))
		p.section(2, _title(c), c, rows)
	return p.text()


func _page_skills() -> String:
	var p := Page.new("Thông số - Kỹ năng", "**Sát thương = Sát thương gốc + Sức tấn công × Hệ số công**, rồi nhân phản ứng/chí mạng, trừ giáp.\nThông số hiếm (xuyên, nảy, số đạn...) chỉ hiện khi kỹ năng có dùng — muốn thêm cho kỹ năng khác thì bảo AI.")
	var users := {}
	for c: CharacterData in _catalog.characters:
		for s: SkillData in [c.basic_attack] + Array(c.skills):
			_add_user(users, s, c.display_name)
	var enemies := _enemies()
	for e: EnemyData in enemies:
		for s: SkillData in e.skills:
			_add_user(users, s, e.display_name)
	var done := {}
	for c: CharacterData in _catalog.characters:
		p.heading(2, "Lớp " + c.display_name)
		for s: SkillData in [c.basic_attack] + Array(c.skills):
			_skill_section(p, s, users, done)
	p.heading(2, "Kỹ năng quái và boss")
	for e: EnemyData in enemies:
		for s: SkillData in e.skills:
			_skill_section(p, s, users, done)
	p.heading(2, "Khác (kỹ năng nối tiếp, thùng nổ...)")
	for s: SkillData in _load_dir("res://data/skills"):
		_skill_section(p, s, users, done)
	return p.text()


func _skill_section(p: Page, s: SkillData, users: Dictionary, done: Dictionary) -> void:
	if s == null or done.has(s.resource_path):
		return
	done[s.resource_path] = true
	var rows := p.fields(s, F.SKILL)
	if not s.statuses.is_empty():
		rows.append(p.info("Gây hiệu ứng", _names(s.statuses)))
	if s.followup_skill:
		rows.append(p.info("Kỹ năng nối tiếp", _name(s.followup_skill)))
	rows.append(p.info("Dùng bởi", ", ".join(PackedStringArray(users.get(s.resource_path, ["(chỉ nối tiếp / vật thể)"])))))
	p.section(3, _title(s), s, rows)


func _page_enemies() -> String:
	var p := Page.new("Thông số - Quái", "Quái không chí mạng (0%) trừ khi đặt Tỉ lệ chí mạng. Đợt quái của từng đấu trường: [[Thông số - Đấu trường]].")
	for e: EnemyData in _enemies():
		var rows := p.fields(e, F.ENEMY.slice(0, 2))
		rows += p.fields(e.base_stats, F.ENEMY_STATS, "base_stats/")
		rows += p.fields(e, F.ENEMY.slice(2))
		if not e.skills.is_empty():
			rows.append(p.info("Kỹ năng", _names(e.skills)))
		if not e.contact_statuses.is_empty():
			rows.append(p.info("Chạm gây hiệu ứng", _names(e.contact_statuses)))
		if not e.loot_table.is_empty():
			rows.append(p.info("Có thể rơi", _names(e.loot_table)))
		if not e.guaranteed_loot.is_empty():
			rows.append(p.info("Luôn rơi", _names(e.guaranteed_loot)))
		for i in e.phases.size():
			var phase: BossPhaseData = e.phases[i]
			for r: Dictionary in p.fields(phase, F.BOSS_PHASE, "phases/%d/" % i):
				r.label = "Pha %d · %s" % [i + 1, r.label]
				rows.append(r)
			if phase.summon:
				rows.append(p.info("Pha %d · Triệu hồi" % (i + 1), _name(phase.summon)))
		p.section(2, _title(e), e, rows)
	return p.text()


func _page_arenas() -> String:
	var p := Page.new("Thông số - Đấu trường", "Mỗi đợt có thể gồm nhiều nhóm quái; quái sinh lần lượt theo Giãn cách sinh.")
	for a: ArenaData in _catalog.arenas:
		var arena_rows := p.fields(a, F.ARENA)
		if a.required_arena != &"" or a.required_item != &"":
			var item := _catalog.find_item(a.required_item)
			var need := _catalog.find_arena(a.required_arena)
			arena_rows.append(p.info("Mở khoá khi", "thắng %s%s" % [need.display_name if need else "-",
				" + có %s" % item.display_name if item else ""]))
		p.section(2, _title(a), a, arena_rows)
		var rows := []
		for w in a.waves.size():
			var wave: WaveData = a.waves[w]
			for j in wave.entries.size():
				var entry: WaveEntry = wave.entries[j]
				for r: Dictionary in p.fields(entry, F.WAVE_ENTRY, "waves/%d/entries/%d/" % [w, j]):
					r.label = "Đợt %d · %s · %s" % [w + 1, _name(entry.enemy), r.label]
					rows.append(r)
		p.section(3, "Đợt quái — " + a.display_name, a, rows)
	return p.text()


func _page_progression() -> String:
	var p := Page.new("Thông số - Lên cấp và nâng cấp")
	var prog: ProgressionData = load("res://data/progression/default_progression.tres")
	p.section(2, "Lên cấp", prog, p.fields(prog, F.PROGRESSION))
	var exp_lines := PackedStringArray(["| Lên cấp | EXP cần |", "|---|---:|"])
	for level in range(1, 11):
		exp_lines.append("| %d → %d | %d |" % [level, level + 1, prog.exp_to_next_level(level)])
	p.paragraph("EXP cần theo cấp (tính từ 2 số trên, chỉ xem):\n\n" + "\n".join(exp_lines))
	p.heading(2, "Thẻ nâng cấp")
	for u: UpgradeData in _load_dir("res://data/upgrades"):
		var rows := p.fields(u, F.NAMED) + p.modifiers(u, F.STAT_NAMES)
		if u.required_skill:
			rows.append(p.info("Nâng cấp kỹ năng", _name(u.required_skill)))
		if u.skill_bonus:
			rows += p.fields(u.skill_bonus, F.SKILL_BONUS, "skill_bonus/")
		rows += p.fields(u, F.UPGRADE_LIMIT)
		rows.append(p.info("Có trong bể lên cấp", "có" if prog.upgrade_pool.has(u) else "không (phần thưởng NPC...)"))
		p.section(3, _title(u), u, rows)
	return p.text()


func _page_equipment() -> String:
	var p := Page.new("Thông số - Trang bị")
	for eq: EquipmentData in _load_dir("res://data/equipment"):
		var rows := p.fields(eq, F.EQUIPMENT) + p.modifiers(eq, F.STAT_NAMES)
		var sources := PackedStringArray()
		for c: CharacterData in _catalog.characters:
			if c.starting_equipment.has(eq):
				sources.append("khởi đầu: " + c.display_name)
		for e: EnemyData in _enemies():
			if e.loot_table.has(eq):
				sources.append("rơi từ: " + e.display_name)
		rows.append(p.info("Lấy ở đâu", ", ".join(sources) if not sources.is_empty() else "—"))
		p.section(2, _title(eq), eq, rows)
	return p.text()


func _page_elements() -> String:
	var p := Page.new("Thông số - Nguyên tố và hiệu ứng", "Đòn có nguyên tố trúng mục tiêu **đang bị** hiệu ứng → phản ứng.")
	var table: ReactionTable = load("res://data/combat/reactions.tres")
	p.heading(2, "Phản ứng nguyên tố")
	for i in table.reactions.size():
		var r: ReactionData = table.reactions[i]
		var rows := p.fields(r, F.REACTION, "reactions/%d/" % i)
		if r.applied_status:
			rows.append(p.info("Gây thêm hiệu ứng", _name(r.applied_status)))
		p.section(3, "%s · `%s`" % [r.display_name, r.id], table, rows)
	p.heading(2, "Hiệu ứng trạng thái")
	for s: StatusEffectData in _load_dir("res://data/status"):
		p.section(3, _title(s), s, p.fields(s, F.STATUS) + p.modifiers(s, F.STAT_NAMES))
	return p.text()


func _page_misc() -> String:
	var p := Page.new("Thông số - Khác")
	var feel: Resource = load("res://data/feel/game_feel.tres")
	p.section(2, "Cảm giác đánh (rung, khựng hình)", feel, p.fields(feel, F.GAME_FEEL))
	var pickups: Resource = load("res://data/pickups/pickups.tres")
	p.section(2, "Ngọc EXP và vật phẩm rơi", pickups, p.fields(pickups, F.PICKUPS))
	var bank: Resource = load("res://data/audio/sound_bank.tres")
	p.section(2, "Âm thanh", bank, p.fields(bank, F.SOUND))
	p.heading(2, "NPC")
	for n: NpcData in _load_dir("res://data/npcs"):
		var rows := p.fields(n, F.NPC)
		if n.blessing:
			rows.append(p.info("Ban phước", _name(n.blessing)))
		p.section(3, _title(n), n, rows)
	return p.text()


func _enemies() -> Array:
	var list := _load_dir("res://data/enemies")
	list.sort_custom(func(a: EnemyData, b: EnemyData) -> bool:
		return TIER_ORDER.find(a.tier) < TIER_ORDER.find(b.tier))
	return list


static func _load_dir(dir: String) -> Array:
	var list := []
	var files := Array(DirAccess.get_files_at(dir))
	files.sort()
	for f: String in files:
		if f.ends_with(".tres"):
			list.append(load(dir.path_join(f)))
	return list


static func _add_user(users: Dictionary, s: SkillData, who: String) -> void:
	if s == null:
		return
	var list: Array = users.get_or_add(s.resource_path, [])
	if not who in list:
		list.append(who)


static func _title(res: Resource) -> String:
	return "%s · `%s`" % [res.get("display_name"), res.resource_path.get_file().get_basename()]


static func _name(res: Resource) -> String:
	if res == null:
		return "—"
	var n: Variant = res.get("display_name")
	return str(n) if n != null and str(n) != "" else res.resource_path.get_file().get_basename()


static func _names(list: Array) -> String:
	var parts := PackedStringArray()
	for res: Resource in list:
		parts.append(_name(res))
	return ", ".join(parts) if not parts.is_empty() else "—"
