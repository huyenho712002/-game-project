class_name DestructibleProp
extends StaticBody2D
## Vật thể phá được (thùng gỗ, thùng nổ). Chặn đường + chặn đạn (layer WORLD).
## Nhận đòn của người chơi qua HurtboxComponent (phe ENEMY). Vỡ -> có thể rơi bình máu (EventBus.heal_dropped),
## và/hoặc tung kỹ năng [death_skill] (vd vụ nổ lửa gây sát thương quái xung quanh).

const BREAK_FADE := 0.2

@export var max_hp := 20.0
@export_range(0.0, 1.0) var heal_drop_chance := 0.0
@export var heal_amount := 20.0
## Kỹ năng tung ra khi vỡ (phe người chơi). Để trống = không.
@export var death_skill: SkillData
@export var break_vfx: PackedScene

@onready var _stats: StatsComponent = $StatsComponent
@onready var _health: HealthComponent = $HealthComponent
@onready var _hurtbox: HurtboxComponent = $HurtboxComponent
@onready var _caster: SkillCasterComponent = $SkillCasterComponent
@onready var _shape: CollisionShape2D = $CollisionShape2D


func _ready() -> void:
	collision_layer = PhysicsLayers.WORLD
	collision_mask = 0
	var base := CharacterStats.new()
	base.max_hp = max_hp
	base.move_speed = 0.0
	_stats.setup(base)
	if death_skill:
		_caster.setup(death_skill, [])
	_health.died.connect(_on_died)


func _on_died() -> void:
	_hurtbox.set_enabled(false)
	_shape.set_deferred("disabled", true)
	if randf() < heal_drop_chance:
		EventBus.heal_dropped.emit(heal_amount, global_position)
	if death_skill:
		_caster.try_cast(SkillCasterComponent.BASIC_SLOT, Vector2.RIGHT)
	if break_vfx:
		EventBus.vfx_requested.emit(break_vfx, global_position + Vector2(0, -8), 0.0)
	var tween := create_tween()
	tween.tween_property(self, "modulate:a", 0.0, BREAK_FADE)
	tween.tween_callback(queue_free)
