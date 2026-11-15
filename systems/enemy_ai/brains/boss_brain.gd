class_name BossBrain
extends EnemyBrain
## Boss nhiều pha (EnemyData.phases). Mỗi pha: tốc độ, bộ kỹ năng, nhịp ra chiêu, đệ tử, màu riêng.
## Đổi pha khi máu tụt qua ngưỡng -> gầm (EventBus.boss_phase_changed), bất tử ngắn.
## Gọi đệ tử qua EventBus.enemy_spawn_requested (WaveSpawner sinh hộ).

const PHASE_SOURCE := &"boss_phase"
const PHASE_CHANGE_INVINCIBILITY := 1.0
## Đứng yên tụ lực bao lâu trước khi tung chiêu (giây).
const CAST_WINDUP := 0.35
## Đệ tử xuất hiện cách boss bao xa (px).
const SUMMON_RADIUS := 48.0

## Dừng lại khi đã đủ gần người chơi (px).
@export var stop_distance := 30.0

var _phase := -1
var _cast_timer := 1.5
var _summon_timer := 0.0
var _windup_left := 0.0
var _pending_slot := -1


func get_desired_velocity(delta: float) -> Vector2:
	var player := find_player()
	_update_phase()
	if player == null or _phase < 0:
		return Vector2.ZERO
	var phase := body.data.phases[_phase]
	_update_summon(phase, delta)

	if _windup_left > 0.0:
		_windup_left -= delta
		if _windup_left <= 0.0:
			body.set_warning(false)
			var aim := player.global_position - body.global_position
			body.cast_skill(_pending_slot, aim, player.global_position)
		return Vector2.ZERO

	_cast_timer -= delta
	if _cast_timer <= 0.0 and not phase.skill_slots.is_empty():
		_cast_timer = phase.cast_interval
		_pending_slot = phase.skill_slots.pick_random()
		if body.is_skill_ready(_pending_slot):
			_windup_left = CAST_WINDUP
			body.set_warning(true)
			return Vector2.ZERO

	var to_player := player.global_position - body.global_position
	if to_player.length() <= stop_distance:
		return Vector2.ZERO
	return to_player.normalized() * body.stats.get_stat(StatIds.MOVE_SPEED)


func _update_phase() -> void:
	var phases := body.data.phases
	if phases.is_empty():
		return
	var ratio := body.health.current / maxf(1.0, body.health.maximum)
	var next := _phase
	for i in phases.size():
		if i > next and ratio <= phases[i].hp_ratio:
			next = i
	if next != _phase:
		_enter_phase(next)


func _enter_phase(index: int) -> void:
	_phase = index
	var phase := body.data.phases[index]
	var speed_mod := StatModifier.new()
	speed_mod.stat = String(StatIds.MOVE_SPEED)
	speed_mod.percent = phase.move_speed_multiplier - 1.0
	var mods: Array[StatModifier] = [speed_mod]
	body.stats.set_modifiers(PHASE_SOURCE, mods)
	body.sprite.self_modulate = body.data.tint * phase.tint
	_summon_timer = phase.summon_interval * 0.5
	if index > 0:
		body.hurtbox.grant_invincibility(PHASE_CHANGE_INVINCIBILITY)
	EventBus.boss_phase_changed.emit(index, phase.display_name)


func _update_summon(phase: BossPhaseData, delta: float) -> void:
	if phase.summon == null or phase.summon_count <= 0:
		return
	_summon_timer -= delta
	if _summon_timer > 0.0:
		return
	_summon_timer = phase.summon_interval
	for i in phase.summon_count:
		var offset := Vector2.RIGHT.rotated(TAU * i / phase.summon_count) * SUMMON_RADIUS
		EventBus.enemy_spawn_requested.emit(phase.summon, body.global_position + offset)
