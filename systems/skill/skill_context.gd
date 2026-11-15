class_name SkillContext
extends RefCounted
## Thông tin một lần thi triển, SkillCasterComponent tạo rồi truyền cho SkillEffect.

var skill: SkillData
var caster: Node2D
## Vị trí xuất phát (toàn cục).
var origin := Vector2.ZERO
## Hướng thi triển (đã chuẩn hoá).
var direction := Vector2.RIGHT
## Điểm mục tiêu (toàn cục) — Vector2.INF nếu không có. Dùng cho nổ vùng at_target.
var target_point := Vector2.INF
## Sức tấn công của người thi triển lúc ra chiêu (để tính sát thương kỹ năng nối tiếp).
var attack_power := 0.0
## Chí mạng của người thi triển lúc ra chiêu.
var crit_chance := 0.0
var crit_damage := 1.5
## Hệ số kích thước (chỉ số skill_size + nâng cấp kỹ năng). 1 = gốc.
var size := 1.0
## Hệ số tầm bay / tầm lướt (nâng cấp kỹ năng). 1 = gốc.
var reach := 1.0
## Sát thương thô đã tính từ chỉ số người dùng.
var damage := 0.0
var target_team: PhysicsLayers.Team = PhysicsLayers.Team.ENEMY


## Tạo context cho [param next_skill] tiếp nối từ context này tại [param at].
func derive(next_skill: SkillData, at: Vector2) -> SkillContext:
	var ctx := SkillContext.new()
	ctx.skill = next_skill
	ctx.caster = caster
	ctx.origin = at
	ctx.direction = direction
	ctx.target_point = at
	ctx.attack_power = attack_power
	ctx.crit_chance = crit_chance
	ctx.crit_damage = crit_damage
	ctx.size = size
	ctx.damage = next_skill.base_damage + attack_power * next_skill.power_ratio
	ctx.target_team = target_team
	return ctx
