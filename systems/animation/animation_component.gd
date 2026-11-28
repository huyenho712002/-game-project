class_name AnimationComponent
extends Node
## Chọn animation 8 hướng cho AnimatedSprite2D.
##
## Quy ước tên animation trong SpriteFrames: "<hành_động>_<hướng>"
##   hành động: idle, run, attack, hurt, death
##   hướng:     e, se, s, sw, w, nw, n, ne   (xem Direction8)
##
## Thứ tự dự phòng khi thiếu animation:
##   1. attack_sw
##   2. attack_se  + lật ngang   (hướng đối xứng)
##   3. attack     + lật theo trái/phải
##   4. (locomotion) idle
## => Art mới chỉ cần thêm animation đúng tên, KHÔNG phải sửa code.

@export var sprite: AnimatedSprite2D

const IDLE := &"idle"
const RUN := &"run"
const MOVING_THRESHOLD := 5.0

## Hành động một lần (attack, hurt...) đang chạy — chặn idle/run đến khi xong.
var _locked := false
## Hành động đang phát (idle/run/attack...) — đổi HƯỚNG trong cùng hành động thì giữ nguyên khung đang chạy,
## không quay về khung 0 (quái đuổi theo đổi hướng liên tục sẽ bị "đứng hình" nếu reset).
var _action := &""


func _ready() -> void:
	sprite.animation_finished.connect(_on_animation_finished)


## Gọi mỗi frame vật lý: tự chọn idle/run theo vận tốc.
func update_locomotion(velocity: Vector2, facing: Vector2) -> void:
	if _locked:
		return
	var action := RUN if velocity.length() > MOVING_THRESHOLD else IDLE
	if not _play(action, facing):
		_play(IDLE, facing)


## Phát hành động một lần (attack, hurt, death). Bỏ qua nếu SpriteFrames chưa có animation đó.
func play_action(action: StringName, facing: Vector2) -> void:
	if _play(action, facing):
		_locked = not sprite.sprite_frames.get_animation_loop(sprite.animation)


func _play(action: StringName, facing: Vector2) -> bool:
	var resolved := _resolve(action, facing)
	if resolved.is_empty():
		return false
	sprite.flip_h = resolved["flip"]
	if sprite.animation != resolved["name"] or not sprite.is_playing():
		var same_action := action == _action and sprite.is_playing()
		var frame := sprite.frame
		var progress := sprite.frame_progress
		sprite.play(resolved["name"])
		if same_action:
			sprite.set_frame_and_progress(mini(frame, sprite.sprite_frames.get_frame_count(sprite.animation) - 1), progress)
	_action = action
	return true


func _resolve(action: StringName, facing: Vector2) -> Dictionary:
	var frames := sprite.sprite_frames
	if frames == null:
		return {}
	var dir := Direction8.name_from_vector(facing)
	var exact := StringName("%s_%s" % [action, dir])
	if frames.has_animation(exact):
		return {"name": exact, "flip": false}
	if Direction8.MIRROR.has(dir):
		var mirrored := StringName("%s_%s" % [action, Direction8.MIRROR[dir]])
		if frames.has_animation(mirrored):
			return {"name": mirrored, "flip": true}
	if frames.has_animation(action):
		var flip := sprite.flip_h
		if absf(facing.x) > 0.01:
			flip = facing.x < 0.0
		return {"name": action, "flip": flip}
	return {}


func _on_animation_finished() -> void:
	_locked = false
