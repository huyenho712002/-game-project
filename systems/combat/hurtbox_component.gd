class_name HurtboxComponent
extends Area2D
## Vùng NHẬN đòn. Phản ứng nguyên tố + chí mạng + trừ giáp (DamageCalculator) -> trừ máu -> gắn hiệu ứng -> báo EventBus.
## Layer tự đặt theo team — không chỉnh tay trong scene.

signal hit_received(info: DamageInfo, final_amount: float)

@export var team: PhysicsLayers.Team = PhysicsLayers.Team.PLAYER
@export var health: HealthComponent
@export var stats: StatsComponent
@export var status: StatusComponent
## Thời gian bất tử sau khi trúng đòn (giây). Quái thường để 0.
@export var invincibility_time := 0.0

var _invincible_left := 0.0


func _ready() -> void:
	monitoring = false
	monitorable = true
	collision_layer = PhysicsLayers.hurtbox_layer(team)
	collision_mask = 0


func _physics_process(delta: float) -> void:
	_invincible_left = maxf(0.0, _invincible_left - delta)


## Trả về true nếu đòn được nhận (không bị chặn bởi bất tử / đã chết).
func receive_hit(info: DamageInfo) -> bool:
	if health == null or health.is_dead or _invincible_left > 0.0:
		return false
	var armor: float = stats.get_stat(StatIds.ARMOR) if stats else 0.0
	var reaction := DamageCalculator.find_reaction(info.element, status)
	var multiplier := reaction.damage_multiplier if reaction else 1.0
	multiplier *= DamageCalculator.roll_critical(info)
	var amount := DamageCalculator.final_damage(info.amount, armor, multiplier)
	health.take_damage(amount)
	if reaction:
		_apply_reaction(reaction)
	if status and not health.is_dead:
		for effect in info.statuses:
			status.apply(effect)
	_invincible_left = invincibility_time
	hit_received.emit(info, amount)
	EventBus.damage_taken.emit(get_parent() as Node2D, amount, global_position, info.is_critical)
	return true


## Bất tử thêm [param seconds] giây (lướt né, hồi sinh...). Không rút ngắn thời gian bất tử đang có.
func grant_invincibility(seconds: float) -> void:
	_invincible_left = maxf(_invincible_left, seconds)


func is_invincible() -> bool:
	return _invincible_left > 0.0


func _apply_reaction(reaction: ReactionData) -> void:
	if status:
		if reaction.consume_status:
			status.remove(reaction.required_status)
		if reaction.applied_status and not health.is_dead:
			status.apply(reaction.applied_status)
	EventBus.reaction_triggered.emit(reaction.display_name, global_position, reaction.color)


func set_enabled(enabled: bool) -> void:
	set_deferred("monitorable", enabled)
