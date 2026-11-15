class_name ArenaData
extends Resource
## Dữ liệu một đấu trường. File mẫu: data/arenas/*.tres

@export var id: StringName
@export var display_name := ""
@export_multiline var description := ""
## Phải thắng đấu trường có id này mới mở khoá (để trống = mở sẵn).
@export var required_arena: StringName
## Kích thước sàn đấu (px).
@export var size := Vector2i(960, 640)
## Ô sàn lặp lại (nên là 32×32).
@export var floor_texture: Texture2D
## Màu ánh sáng môi trường (tối = dark fantasy).
@export var ambient_color := Color(0.5, 0.46, 0.62)

@export_group("Props")
## Vật thể đặt sẵn trong sân: thùng, bẫy, NPC... (PropPlacement).
@export var props: Array[PropPlacement] = []

@export_group("Waves")
@export var waves: Array[WaveData] = []
## Nghỉ giữa các đợt (giây).
@export var time_between_waves := 3.0
## Chờ bao lâu (giây) sau đợt cuối rồi mới báo thắng — để vật phẩm kịp bay về người chơi.
@export var victory_delay := 2.5
## Quái không sinh gần người chơi hơn khoảng này (px).
@export var min_spawn_distance := 200.0
## Quái không sinh sát tường hơn khoảng này (px).
@export var spawn_margin := 24.0
