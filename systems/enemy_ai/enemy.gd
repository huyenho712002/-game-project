class_name Enemy
extends CharacterBody2D
## Quái dùng chung cho mọi loại — khác nhau hoàn toàn bởi EnemyData.
## Gán [member data] trước add_child (WaveSpawner làm việc này).
## Di chuyển = vận tốc từ Brain + lực đẩy lùi.

const DEFAULT_BRAIN := preload("res://systems/enemy_ai/brains/chase_brain.tscn")
## Lực đẩy lùi giảm bao nhiêu px/s mỗi giây.
const KNOCKBACK_DECAY := 900.0
const DEATH_FADE_TIME := 0.35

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
@onready var anim: AnimationComponent = $AnimationComponent

var brain: EnemyBrain
var facing := Vector2.DOWN
var _knockback := Vector2.ZERO


func _ready() -> void:
	add_to_group(Groups.ENEMY)
	collision_layer = PhysicsLayers.ENEMY
	collision_mask = PhysicsLayers.WORLD | PhysicsLayers.ENEMY
	health.died.connect(_on_died)
	hurtbox.hit_received.connect(_on_hit_received)
	health.damaged.connect(_on_damaged)
	_apply_data()
	_fade_in()


func _apply_data() -> void:
	sprite.sprite_frames = data.sprite_frames
	sprite.position = data.sprite_offset
	sprite.self_modulate = data.tint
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
	_knockback = info.direction * info.knockback


func _on_damaged(_amount: float) -> void:
	if not health.is_dead:
		anim.play_action(&"hurt", facing)


func _on_died() -> void:
	remove_from_group(Groups.ENEMY)
	contact_hitbox.active = false
	hurtbox.set_enabled(false)
	body_shape.set_deferred("disabled", true)
	EventBus.enemy_died.emit(data.id, global_position, data.exp_reward)
	anim.play_action(&"death", facing)
	var tween := create_tween()
	tween.tween_property(self, "modulate:a", 0.0, DEATH_FADE_TIME)
	tween.tween_callback(queue_free)


func _fade_in() -> void:
	modulate.a = 0.0
	create_tween().tween_property(self, "modulate:a", 1.0, 0.3)
