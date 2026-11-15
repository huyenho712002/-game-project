class_name SelfBuff
extends SkillEffect
## Tự cường hoá / biến hình (vd Thần võ): gắn [SkillData.statuses] lên CHÍNH người thi triển,
## rồi hào quang bám theo người suốt thời gian hiệu ứng: quầng sáng, vòng hào quang trên đầu, ánh sáng phủ nhẹ
## (PointLight2D), hạt sáng bay lên. Lúc kích hoạt có vòng sáng bùng ra + rung màn hình.
## Chỉ số cường hoá nằm trong data/status/<id>.tres (modifiers) — không nằm trong code.

const BODY_OFFSET := Vector2(0, -14)
const FADE_TIME := 0.6
const PULSE_SPEED := 5.0
const BURST_TIME := 0.45

@onready var _glow: Sprite2D = $Glow
@onready var _halo: Sprite2D = $Halo
@onready var _burst: Sprite2D = $Burst
@onready var _light: PointLight2D = $PointLight2D
@onready var _motes: CPUParticles2D = $Motes

var _status: StatusComponent
var _status_id: StringName
var _duration := 0.0
var _time := 0.0
var _light_energy := 0.0
var _glow_scale := Vector2.ONE


func _ready() -> void:
	if is_instance_valid(context.caster):
		_status = context.caster.get(&"status") as StatusComponent
	for effect: StatusEffectData in context.skill.statuses:
		if _status:
			_status.apply(effect)
		if effect.duration > _duration:
			_duration = effect.duration
			_status_id = effect.id
	_duration = maxf(_duration, context.skill.lifetime)
	_light_energy = _light.energy
	_glow_scale = _glow.scale * context.size
	_follow()
	_burst.scale = Vector2.ONE * 0.2
	var tween := create_tween().set_parallel()
	tween.tween_property(_burst, "scale", Vector2.ONE * 2.6, BURST_TIME).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_CUBIC)
	tween.tween_property(_burst, "modulate:a", 0.0, BURST_TIME)
	EventBus.camera_shake_requested.emit(4.0, 0.3)


func _process(delta: float) -> void:
	_time += delta
	if not is_instance_valid(context.caster) or _ended_early():
		_time = maxf(_time, _duration - FADE_TIME)
		_duration = minf(_duration, _time + FADE_TIME)
	else:
		_follow()
	var pulse := 1.0 + 0.08 * sin(_time * PULSE_SPEED)
	_glow.scale = _glow_scale * pulse
	_halo.modulate.a = 0.7 + 0.3 * sin(_time * 3.0)
	var fade := clampf((_duration - _time) / FADE_TIME, 0.0, 1.0)
	modulate.a = fade
	_light.energy = _light_energy * fade * pulse
	_motes.emitting = fade > 0.5
	if _time >= _duration:
		queue_free()


func _follow() -> void:
	global_position = context.caster.global_position + BODY_OFFSET


## Hiệu ứng bị gỡ sớm (người thi triển chết -> clear_all).
func _ended_early() -> bool:
	return _status != null and _status_id != &"" and _time > 0.1 and not _status.has_status(_status_id)
