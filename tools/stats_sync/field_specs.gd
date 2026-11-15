extends RefCounted
## Công cụ thông số: nhãn tiếng Việt + giải thích cho từng thuộc tính dữ liệu.
## Mỗi dòng: [tên thuộc tính, nhãn, giải thích, luôn hiện (false = chỉ hiện khi khác mặc định)].
## Thêm thuộc tính mới vào Resource → thêm 1 dòng ở đây để nó hiện trong Obsidian.

const STAT_NAMES := {
	"max_hp": "Máu tối đa", "move_speed": "Tốc độ chạy", "attack_power": "Sức tấn công",
	"armor": "Giáp", "attack_speed": "Tốc đánh", "pickup_radius": "Tầm hút đồ",
	"skill_haste": "Giảm hồi chiêu", "crit_chance": "Tỉ lệ chí mạng", "crit_damage": "Sát thương chí mạng",
	"skill_size": "Cỡ kỹ năng",
}

const STATS := [
	["max_hp", "Máu tối đa", "", true],
	["move_speed", "Tốc độ chạy", "px/giây", true],
	["attack_power", "Sức tấn công", "nhân với Hệ số công của kỹ năng", true],
	["armor", "Giáp", "trừ thẳng vào mỗi đòn nhận (tối thiểu còn 1)", true],
	["attack_speed", "Tốc đánh", "1 = thường; 1.5 = đánh thường hồi nhanh hơn 50%", true],
	["pickup_radius", "Tầm hút đồ", "px", false],
	["skill_haste", "Giảm hồi chiêu", "0.25 → hồi chiêu chia 1.25", false],
	["crit_chance", "Tỉ lệ chí mạng", "0.05 = 5%", true],
	["crit_damage", "Sát thương chí mạng", "1.5 = 150% sát thương", true],
	["skill_size", "Cỡ kỹ năng", "0.4 = mọi đòn/kỹ năng to hơn 40%", false],
]

const ENEMY_STATS := [
	["max_hp", "Máu tối đa", "", true],
	["move_speed", "Tốc độ chạy", "px/giây", true],
	["attack_power", "Sức tấn công", "dùng cho kỹ năng của quái", true],
	["armor", "Giáp", "trừ thẳng vào mỗi đòn nhận", true],
	["crit_chance", "Tỉ lệ chí mạng", "0.05 = 5%", false],
]

const CHARACTER := [
	["display_name", "Tên hiển thị", "", true],
	["invincibility_time", "Bất tử sau khi trúng đòn", "giây", true],
	["acceleration", "Gia tốc", "px/giây² — cao = bẻ lái gắt", true],
	["dash_speed", "Lướt: tốc độ", "px/giây", true],
	["dash_duration", "Lướt: thời gian", "giây", true],
	["dash_cooldown", "Lướt: hồi chiêu", "giây", true],
	["dash_invincibility", "Lướt: bất tử", "giây", true],
	["aim_assist_angle", "Tự ngắm: góc", "độ (chỉ khi dùng bàn phím)", true],
	["aim_assist_range", "Tự ngắm: tầm", "px", true],
]

const SKILL := [
	["display_name", "Tên hiển thị", "", true],
	["description", "Mô tả", "", true],
	["cooldown", "Hồi chiêu", "giây", true],
	["base_damage", "Sát thương gốc", "sát thương = gốc + công × hệ số", true],
	["power_ratio", "Hệ số công", "1 = 100% sức tấn công", true],
	["knockback", "Đẩy lùi", "px/giây", true],
	["element", "Nguyên tố", "", true],
	["scales_with_attack_speed", "Theo tốc đánh", "có = hồi chiêu giảm theo Tốc đánh", false],
	["projectile_count", "Số đạn", "bắn hình quạt khi > 1", false],
	["spread_degrees", "Góc toả", "độ", false],
	["pierce", "Xuyên", "số mục tiêu xuyên qua thêm", false],
	["speed", "Tốc độ bay", "px/giây", false],
	["max_distance", "Tầm bay", "px", false],
	["lifetime", "Thời gian tồn tại", "giây", false],
	["radius", "Bán kính", "px (nổ vùng)", false],
	["telegraph_time", "Báo trước", "giây hiện vòng cảnh báo trước khi nổ", false],
	["at_target", "Nổ tại mục tiêu", "có = nổ ở chỗ chuột/quái thay vì quanh người", false],
	["chain_count", "Số lần nảy", "sét chuỗi", false],
	["chain_range", "Tầm nảy", "px", false],
	["spawn_distance", "Khoảng cách ra chiêu", "px tính từ người", false],
	["effect_scale", "Độ to hiệu ứng", "1 = gốc", false],
]

const ENEMY := [
	["display_name", "Tên hiển thị", "", true],
	["tier", "Hạng", "", true],
	["exp_reward", "EXP rơi ra", "", true],
	["contact_damage", "Sát thương chạm", "", true],
	["contact_knockback", "Đẩy lùi khi chạm", "px/giây", true],
	["aggro_range", "Tầm phát hiện", "px", false],
	["loot_chance", "Tỉ lệ rơi trang bị", "0.3 = 30%", false],
]

const BOSS_PHASE := [
	["display_name", "Tên pha", "", true],
	["hp_ratio", "Bắt đầu khi máu còn", "0.5 = 50%", true],
	["move_speed_multiplier", "Nhân tốc độ chạy", "", true],
	["skill_slots", "Kỹ năng dùng", "số thứ tự kỹ năng (0, 1, 2...) cách nhau dấu phẩy", true],
	["cast_interval", "Giãn cách ra chiêu", "giây", true],
	["summon_count", "Số quái triệu hồi", "", true],
	["summon_interval", "Giãn cách triệu hồi", "giây", true],
]

const ARENA := [
	["display_name", "Tên hiển thị", "", true],
	["description", "Mô tả", "", true],
	["time_between_waves", "Nghỉ giữa các đợt", "giây", true],
	["victory_delay", "Chờ nhặt đồ trước khi thắng", "giây", true],
	["min_spawn_distance", "Quái sinh cách người tối thiểu", "px", true],
]

const WAVE_ENTRY := [
	["count", "Số lượng", "", true],
	["spawn_interval", "Giãn cách sinh", "giây", true],
	["start_delay", "Chờ trước khi sinh", "giây", true],
]

const NAMED := [
	["display_name", "Tên hiển thị", "", true],
	["description", "Mô tả", "", true],
]

const EQUIPMENT := [
	["display_name", "Tên hiển thị", "", true],
	["slot", "Ô trang bị", "", true],
	["description", "Mô tả", "", true],
]

const STATUS := [
	["display_name", "Tên hiển thị", "", true],
	["duration", "Thời gian", "giây", true],
	["tick_interval", "Nhịp gây sát thương", "giây (0 = không gây)", true],
	["damage_per_tick", "Sát thương mỗi nhịp", "", true],
	["stuns", "Làm choáng", "có/không", true],
]

const REACTION := [
	["display_name", "Tên hiện trên màn hình", "", true],
	["trigger_element", "Đòn nguyên tố", "", true],
	["required_status", "Mục tiêu đang bị", "id hiệu ứng: slow, burn, shock, freeze, poison...", true],
	["damage_multiplier", "Nhân sát thương", "2 = gấp đôi", true],
	["consume_status", "Xoá hiệu ứng cũ", "", true],
]

const PROGRESSION := [
	["base_exp", "EXP lên cấp 2", "", true],
	["exp_growth", "Hệ số tăng EXP", "mỗi cấp cần gấp bấy nhiêu lần cấp trước", true],
	["choices_per_level", "Số thẻ nâng cấp mỗi lần", "", true],
]

const NPC := [
	["display_name", "Tên hiển thị", "", true],
	["service", "Dịch vụ", "", true],
	["heal_ratio", "Hồi máu", "0.5 = 50% máu tối đa", true],
	["uses", "Số lần dùng", "", true],
	["offer_text", "Câu mời", "", true],
]

const PICKUPS := [
	["big_exp_value", "Giá trị ngọc EXP lớn", "EXP", true],
	["max_orbs_per_enemy", "Số ngọc tối đa mỗi quái", "", true],
	["pop_speed", "Tốc độ văng ra", "px/giây", true],
	["magnet_acceleration", "Gia tốc hút", "px/giây²", true],
	["magnet_max_speed", "Tốc độ hút tối đa", "px/giây", true],
	["collect_distance", "Khoảng cách nhặt", "px", true],
]

const SOUND := [
	["music_volume", "Âm lượng nhạc nền gốc", "0–1", true],
	["repeat_cooldown", "Chống lặp âm", "giây giữa 2 lần phát cùng 1 âm", true],
	["max_voices", "Số âm cùng lúc tối đa", "", true],
]

const GAME_FEEL := [
	["player_hurt_shake", "Người chơi trúng đòn: rung", "px", true],
	["player_hurt_shake_time", "Người chơi trúng đòn: thời gian rung", "giây", true],
	["player_hurt_hitstop", "Người chơi trúng đòn: khựng hình", "giây", true],
	["heavy_hit_damage", "Đòn nặng từ", "sát thương ≥ số này mới khựng/rung", true],
	["heavy_hit_hitstop", "Đòn nặng: khựng hình", "giây", true],
	["heavy_hit_shake", "Đòn nặng: rung", "px", true],
	["heavy_hit_shake_time", "Đòn nặng: thời gian rung", "giây", true],
	["kill_shake", "Giết quái: rung", "px", true],
	["kill_shake_time", "Giết quái: thời gian rung", "giây", true],
	["big_kill_exp", "Quái lớn khi EXP ≥", "", true],
	["big_kill_shake", "Giết quái lớn: rung", "px", true],
	["big_kill_shake_time", "Giết quái lớn: thời gian rung", "giây", true],
	["big_kill_hitstop", "Giết quái lớn: khựng hình", "giây", true],
	["hitstop_time_scale", "Tốc độ game khi khựng", "0.05 = chậm còn 5%", true],
	["hitstop_min_interval", "Giãn cách khựng tối thiểu", "giây", true],
	["reaction_shake", "Phản ứng nguyên tố: rung", "px", true],
	["reaction_shake_time", "Phản ứng nguyên tố: thời gian rung", "giây", true],
	["dash_shake", "Lướt: rung", "px", true],
	["dash_shake_time", "Lướt: thời gian rung", "giây", true],
]

const UPGRADE_LIMIT := [
	["max_stacks", "Chọn tối đa", "số lần trong 1 trận (0 = không giới hạn)", false],
]

const SKILL_BONUS := [
	["damage_percent", "Kỹ năng: + sát thương", "0.15 = +15% mỗi lần chọn", true],
	["size_percent", "Kỹ năng: + kích thước", "0.25 = to hơn 25% mỗi lần chọn", true],
	["reach_percent", "Kỹ năng: + tầm bay/lướt", "0.25 = xa hơn 25% mỗi lần chọn", true],
]
