class_name SkillEffect
extends Node2D
## Lớp gốc cho mọi scene kỹ năng (chém, đạn, vùng nổ...).
## Vòng đời: SkillCasterComponent gọi setup(context) TRƯỚC add_child -> _ready -> tự queue_free khi xong.

var context: SkillContext


func setup(ctx: SkillContext) -> void:
	context = ctx


## Đổ thông số sát thương vào hitbox con.
func configure_hitbox(hitbox: HitboxComponent) -> void:
	hitbox.set_target_team(context.target_team)
	hitbox.damage = context.damage
	hitbox.knockback = context.skill.knockback
	hitbox.statuses = context.skill.statuses
	hitbox.source = context.caster


## Giai đoạn 3: va chạm.
func spawn_impact_vfx(at: Vector2) -> void:
	_request_vfx(context.skill.impact_vfx, at)


## Giai đoạn 4: kết thúc.
func spawn_end_vfx(at: Vector2) -> void:
	_request_vfx(context.skill.end_vfx, at)


func _request_vfx(scene: PackedScene, at: Vector2) -> void:
	if scene:
		EventBus.vfx_requested.emit(scene, at, rotation)
