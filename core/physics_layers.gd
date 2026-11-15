class_name PhysicsLayers
extends RefCounted
## Bảng layer va chạm — khớp với [layer_names] trong project.godot.
## QUY TẮC: không gõ số layer trực tiếp trong scene/script; luôn dùng các hằng số ở đây.

enum Team { PLAYER, ENEMY }

const WORLD := 1            # layer 1: tường, vật cản
const PLAYER := 2           # layer 2: thân người chơi
const ENEMY := 4            # layer 3: thân quái
const PLAYER_HURTBOX := 8   # layer 4: vùng nhận đòn của người chơi
const ENEMY_HURTBOX := 16   # layer 5: vùng nhận đòn của quái


## Layer của hurtbox thuộc phe [param team].
static func hurtbox_layer(team: Team) -> int:
	return PLAYER_HURTBOX if team == Team.PLAYER else ENEMY_HURTBOX


## Phe đối địch của [param team].
static func opponent(team: Team) -> Team:
	return Team.ENEMY if team == Team.PLAYER else Team.PLAYER
