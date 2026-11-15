class_name SpikeTrap
extends Node2D
## Bẫy gai: nghỉ -> nhấp nháy báo trước -> trồi gai (gây sát thương CẢ người chơi lẫn quái) -> thu gai.
## Hai HitboxComponent: một đánh phe người chơi, một đánh phe quái. Sprite 2 khung: [thu, trồi].

enum State { IDLE, WARN, ACTIVE }

@export var damage := 12.0
@export var knockback := 80.0
@export var idle_time := 2.2
@export var warn_time := 0.6
@export var active_time := 0.5
## Lệch pha ban đầu để các bẫy không trồi cùng lúc.
@export var start_offset := 0.0

@onready var _sprite: Sprite2D = $Sprite2D
@onready var _hit_player: HitboxComponent = $HitPlayer
@onready var _hit_enemy: HitboxComponent = $HitEnemy

var _state := State.IDLE
var _time_left := 0.0


func _ready() -> void:
	z_index = -1
	for hitbox: HitboxComponent in [_hit_player, _hit_enemy]:
		hitbox.damage = damage
		hitbox.knockback = knockback
		hitbox.source = self
		hitbox.active = false
	_enter(State.IDLE, idle_time + start_offset)


func _physics_process(delta: float) -> void:
	_time_left -= delta
	if _state == State.WARN:
		_sprite.modulate = Color.WHITE.lerp(Color(2.0, 0.6, 0.5), (sin(_time_left * 30.0) + 1.0) * 0.5)
	if _time_left > 0.0:
		return
	match _state:
		State.IDLE:
			_enter(State.WARN, warn_time)
		State.WARN:
			_enter(State.ACTIVE, active_time)
		State.ACTIVE:
			_enter(State.IDLE, idle_time)


func _enter(state: State, duration: float) -> void:
	_state = state
	_time_left = duration
	var active := state == State.ACTIVE
	_sprite.frame = 1 if active else 0
	_sprite.modulate = Color.WHITE
	for hitbox: HitboxComponent in [_hit_player, _hit_enemy]:
		hitbox.active = active
		if active:
			hitbox.reset_hits()
