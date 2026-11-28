class_name SkillEffect
extends Node2D
## Lớp gốc cho mọi scene kỹ năng (chém, đạn, vùng nổ, sét chuỗi...).
## Vòng đời: SkillCasterComponent gọi setup(context) TRƯỚC add_child -> _ready -> tự queue_free khi xong.

var context: SkillContext
var _followup_done := false


func setup(ctx: SkillContext) -> void:
	context = ctx


## Đổ thông số sát thương vào hitbox con.
func configure_hitbox(hitbox: HitboxComponent) -> void:
	hitbox.set_target_team(context.target_team)
	hitbox.damage = context.damage
	hitbox.knockback = context.skill.knockback
	hitbox.statuses = context.skill.statuses
	hitbox.element = StringName(context.skill.element)
	hitbox.crit_chance = context.crit_chance
	hitbox.crit_damage = context.crit_damage
	hitbox.source = context.caster if is_instance_valid(context.caster) else null


## Gói sát thương cho các effect gây đòn trực tiếp (không qua HitboxComponent) — vd sét chuỗi.
func make_damage_info(direction: Vector2) -> DamageInfo:
	var info := DamageInfo.new()
	info.amount = context.damage
	info.source = context.caster if is_instance_valid(context.caster) else null
	info.direction = direction.normalized()
	info.knockback = context.skill.knockback
	info.statuses = context.skill.statuses
	info.element = StringName(context.skill.element)
	info.crit_chance = context.crit_chance
	info.crit_damage = context.crit_damage
	return info


## Độ to cuối cùng = effect_scale của kỹ năng × size của context (chỉ số skill_size + nâng cấp).
func size_factor() -> float:
	return context.skill.effect_scale * context.size


## Ảnh thay thế + tỉ lệ từ SkillData (nếu có) cho sprite của effect.
func apply_texture(sprite: Sprite2D) -> void:
	if context.skill.effect_texture:
		sprite.texture = context.skill.effect_texture
	sprite.scale *= size_factor()


## Giai đoạn 3: va chạm.
func spawn_impact_vfx(at: Vector2) -> void:
	_request_vfx(context.skill.impact_vfx, at)


## Giai đoạn 4: kết thúc. Kèm kỹ năng nối tiếp (followup_skill) nếu có.
func spawn_end_vfx(at: Vector2) -> void:
	_request_vfx(context.skill.end_vfx, at)
	spawn_followup(at)


## Sinh kỹ năng nối tiếp tại [param at] (vd cầu lửa nổ vùng). Chỉ gọi 1 lần mỗi effect.
func spawn_followup(at: Vector2) -> void:
	var next := context.skill.followup_skill
	if _followup_done or next == null or next.effect_scene == null or not is_inside_tree():
		return
	_followup_done = true
	var effect := next.effect_scene.instantiate() as SkillEffect
	effect.setup(context.derive(next, at))
	get_parent().add_child.call_deferred(effect)


func _request_vfx(scene: PackedScene, at: Vector2) -> void:
	if scene:
		EventBus.vfx_requested.emit(scene, at, rotation)
