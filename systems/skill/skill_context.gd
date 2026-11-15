class_name SkillContext
extends RefCounted
## Thông tin một lần thi triển, SkillCasterComponent tạo rồi truyền cho SkillEffect.

var skill: SkillData
var caster: Node2D
## Vị trí xuất phát (toàn cục).
var origin := Vector2.ZERO
## Hướng thi triển (đã chuẩn hoá).
var direction := Vector2.RIGHT
## Sát thương thô đã tính từ chỉ số người dùng.
var damage := 0.0
var target_team: PhysicsLayers.Team = PhysicsLayers.Team.ENEMY
