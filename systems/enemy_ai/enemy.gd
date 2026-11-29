class_name Enemy
extends CharacterBody2D
## Quái dùng chung cho mọi loại — khác nhau hoàn toàn bởi EnemyData.
## Gán [member data] trước add_child (WaveSpawner làm việc này).
## Di chuyển = vận tốc từ Brain + lực đẩy lùi. Brain gọi cast_skill() / set_warning() để ra đòn.
## Boss (tier "boss"/"mini_boss"): báo thanh máu cho HUD qua EventBus.

const DEFAULT_BRAIN := preload("res://systems/enemy_ai/brains/chase_brain.tscn")
## Lực đẩy lùi giảm bao nhiêu px/s mỗi giây.
const KNOCKBACK_DECAY := 900.0
const DEATH_FADE_TIME := 0.35
const BOSS_TIERS := ["mini_boss", "boss"]

@export var data: EnemyData

@onready var sprite: AnimatedSprite2D = $Sprite
@onready var shadow: Sprite2D = $Shadow
@onready var body_shape: CollisionShape2D = $CollisionShape2D
@onready var stats: StatsComponent = $StatsComponent
@onready var health: HealthComponent = $HealthComponent
@onready var status: StatusComponent = $StatusComponent
@onready var hurtbox: HurtboxComponent = $HurtboxComponent
@onready var hurtbox_shape: CollisionShape2D = $HurtboxComponent/CollisionShape2D
@onready var contact_hitbox: HitboxComponent = $ContactHitbox
@onready var contact_shape: CollisionShape2D = $ContactHitbox/CollisionShape2D
@onready var caster: SkillCasterComponent = $SkillCasterComponent
@onready var anim: AnimationComponent = $AnimationComponent
@onready var feedback: VisualFeedbackComponent = $VisualFeedbackComponent

var brain: EnemyBrain
var facing := Vector2.DOWN
var _knockback := Vector2.ZERO


func _ready() -> void:
	add_to_group(Groups.ENEMY)
	collision_layer = PhysicsLayers.ENEMY
	collision_mask = PhysicsLayers.WORLD | PhysicsLayers.ENEMY
	health.died.connect(_on_died)
	health.damaged.connect(_on_damaged)
	hurtbox.hit_received.connect(_on_hit_received)
	_apply_data()
	_fade_in()
	if is_boss():
		health.health_changed.connect(func(current: float, maximum: float) -> void: EventBus.boss_health_changed.emit(current, maximum))
		EventBus.boss_spawned.emit(data.display_name, health.maximum)


## 2.5D (Arena gọi theo vị trí y): thu nhỏ hình + bóng khi đứng xa. 1 = cỡ gốc.
func set_depth_scale(depth: float) -> void:
	sprite.scale = Vector2.ONE * data.sprite_scale * depth
	sprite.position = data.sprite_offset * depth
	shadow.scale = Vector2.ONE * data.shadow_scale * depth


func is_boss() -> bool:
	return data.tier in BOSS_TIERS


## Brain gọi: ra kỹ năng ở [param slot] (index trong EnemyData.skills). Trả về false nếu đang hồi chiêu.
func cast_skill(slot: int, direction: Vector2, target: Vector2 = Vector2.INF) -> bool:
	if health.is_dead or status.is_stunned():
		return false
	if caster.try_cast(slot, direction, target):
		facing = direction
		anim.play_action(&"attack", direction)
		return true
	return false


func is_skill_ready(slot: int) -> bool:
	return caster.is_ready(slot)


## Brain gọi: bật/tắt nhấp nháy cảnh báo (sắp lao tới, sắp tung chiêu).
func set_warning(on: bool) -> void:
	feedback.set_warning(on)


func _apply_data() -> void:
	sprite.sprite_frames = data.sprite_frames
	sprite.position = data.sprite_offset
	sprite.scale = Vector2.ONE * data.sprite_scale
	sprite.self_modulate = data.tint
	sprite.material = Player.OUTLINE_MATERIAL
	shadow.scale = Vector2.ONE * data.shadow_scale

	# Shape tạo mới cho từng con — không sửa shape dùng chung của scene.
	var body_circle := CircleShape2D.new()
	body_circle.radius = data.body_radius
	body_shape.shape = body_circle

	var hurt_rect := RectangleShape2D.new()
	hurt_rect.size = data.hurtbox_size
	hurtbox_shape.shape = hurt_rect
	hurtbox_shape.position = Vector2(0, -data.hurtbox_size.y / 2.0)

	var contact_circle := CircleShape2D.new()
	contact_circle.radius = data.body_radius + 3.0
	contact_shape.shape = contact_circle

	stats.setup(data.base_stats)

	contact_hitbox.damage = data.contact_damage
	contact_hitbox.knockback = data.contact_knockback
	contact_hitbox.statuses = data.contact_statuses
	contact_hitbox.source = self

	caster.cast_offset = Vector2(0, data.sprite_offset.y)
	if data.skills.is_empty():
		caster.setup(null, [])
	else:
		caster.setup(data.skills[0], data.skills.slice(1))

	var brain_scene: PackedScene = data.brain_scene if data.brain_scene else DEFAULT_BRAIN
	brain = brain_scene.instantiate() as EnemyBrain
	brain.body = self
	add_child(brain)


func _physics_process(delta: float) -> void:
	if health.is_dead:
		return
	var desired := Vector2.ZERO
	if not status.is_stunned():
		desired = brain.get_desired_velocity(delta)
	velocity = desired + _knockback
	_knockback = _knockback.move_toward(Vector2.ZERO, KNOCKBACK_DECAY * delta)
	move_and_slide()
	if not desired.is_zero_approx():
		facing = desired
	anim.update_locomotion(desired, facing)


func _on_hit_received(info: DamageInfo, _amount: float) -> void:
	# Boss khó bị đẩy lùi hơn.
	var resist := 0.25 if is_boss() else 1.0
	_knockback = info.direction * info.knockback * resist


func _on_damaged(_amount: float) -> void:
	if not health.is_dead and not is_boss():
		anim.play_action(&"hurt", facing)


func _on_died() -> void:
	remove_from_group(Groups.ENEMY)
	contact_hitbox.active = false
	hurtbox.set_enabled(false)
	body_shape.set_deferred("disabled", true)
	set_warning(false)
	EventBus.enemy_died.emit(data.id, global_position, data.exp_reward)
	if is_boss():
		EventBus.boss_defeated.emit()
	_roll_loot()
	anim.play_action(&"death", facing)
	var tween := create_tween()
	tween.tween_property(self, "modulate:a", 0.0, DEATH_FADE_TIME)
	tween.tween_callback(queue_free)


func _roll_loot() -> void:
	for item in data.guaranteed_loot:
		if item:
			EventBus.equipment_dropped.emit(item, global_position)
	if data.loot_table.is_empty() or randf() >= data.loot_chance:
		return
	EventBus.equipment_dropped.emit(data.loot_table.pick_random(), global_position)


func _fade_in() -> void:
	modulate.a = 0.0
	create_tween().tween_property(self, "modulate:a", 1.0, 0.3)
