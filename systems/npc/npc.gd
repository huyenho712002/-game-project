class_name Npc
extends Node2D
## NPC đứng yên trong đấu trường. Người chơi vào tầm + nhấn F -> EventBus.dialogue_requested.
## Hội thoại xong (dialogue_closed) + đồng ý -> áp dịch vụ lên Player qua API công khai của component.
## Arena tạo từ PropPlacement và gán [member data].

## Chặn mở lại hội thoại ngay sau khi vừa đóng (cùng phím F).
const REOPEN_DELAY := 0.4
const BLESSING_SOURCE := &"npc_blessing"

@export var data: NpcData
@export var interact_range := 40.0

@onready var _sprite: AnimatedSprite2D = $Sprite
@onready var _prompt: Label = $Prompt

var _uses_left := 0
var _talking := false
var _cooldown := 0.0


func _ready() -> void:
	add_to_group(Groups.NPC)
	_sprite.sprite_frames = data.sprite_frames
	_sprite.position = data.sprite_offset
	if data.sprite_frames and data.sprite_frames.has_animation(&"idle"):
		_sprite.play(&"idle")
	_prompt.text = "[%s] %s" % [GameInput.key_label(GameInput.INTERACT), data.display_name]
	_prompt.visible = false
	_uses_left = data.uses
	EventBus.dialogue_closed.connect(_on_dialogue_closed)


func _process(delta: float) -> void:
	_cooldown = maxf(0.0, _cooldown - delta)
	var player := get_tree().get_first_node_in_group(Groups.PLAYER) as Node2D
	var in_range := player != null and player.global_position.distance_to(global_position) <= interact_range
	_prompt.visible = in_range and not _talking
	if in_range and not _talking and _cooldown <= 0.0 and Input.is_action_just_pressed(GameInput.INTERACT):
		interact()


## Mở hội thoại (cũng dùng cho smoke test).
func interact() -> void:
	_talking = true
	var has_offer := _uses_left > 0 and data.service != "none" and data.offer_text != ""
	var lines := data.lines if has_offer or data.done_lines.is_empty() else data.done_lines
	EventBus.dialogue_requested.emit(data.id, data.display_name, lines, data.offer_text if has_offer else "")


func _on_dialogue_closed(npc_id: StringName, accepted: bool) -> void:
	if npc_id != data.id or not _talking:
		return
	_talking = false
	_cooldown = REOPEN_DELAY
	if accepted and _uses_left > 0:
		_uses_left -= 1
		_apply_service()


func _apply_service() -> void:
	var player := get_tree().get_first_node_in_group(Groups.PLAYER) as Player
	if player == null:
		return
	match data.service:
		"heal":
			player.health.heal(player.health.maximum * data.heal_ratio)
			EventBus.toast_requested.emit("%s hồi máu cho bạn" % data.display_name)
			EventBus.pickup_collected.emit(&"heal", player.global_position)
		"blessing":
			if data.blessing:
				player.stats.add_modifiers(BLESSING_SOURCE, data.blessing.modifiers)
				EventBus.toast_requested.emit("Được ban phước: %s" % data.blessing.display_name)
				EventBus.pickup_collected.emit(&"item", player.global_position)
