class_name ArenaData
extends Resource
## Dữ liệu một đấu trường. File mẫu: data/arenas/*.tres

@export var id: StringName
@export var display_name := ""
@export_multiline var description := ""
## Phải thắng đấu trường có id này mới mở khoá (để trống = mở sẵn).
@export var required_arena: StringName
## Phải có vật phẩm này trong Kho đồ mới mở khoá (id trang bị, vd. chiến lợi phẩm của boss bản đồ trước). Trống = không cần.
@export var required_item: StringName
## Kích thước sàn đấu (px). Có hình nền vẽ sẵn → cỡ cả bức tranh (camera đi trong khung này).
@export var size := Vector2i(960, 640)
## Ô sàn lặp lại (nên là 32×32).
@export var floor_texture: Texture2D
## Màu ánh sáng môi trường (tối = dark fantasy).
@export var ambient_color := Color(0.5, 0.46, 0.62)

@export_group("Hình nền vẽ sẵn")
## Scene hình nền nhiều lớp (vd. assets/maps/norse_ruins/norse_ruins.tscn). Có → bỏ sàn lặp + viền.
@export var backdrop_scene: PackedScene
## Vùng đi được bên trong bức tranh (px): tường bao, quái sinh trong vùng này. Rỗng = cả [member size].
@export var walk_area := Rect2i()
## 2.5D: cỡ nhân vật/quái khi đứng ở mép XA (trên cùng) vùng đi được, mép gần = 1. 0.82 = xa nhỏ hơn 18%. 1 = tắt.
@export_range(0.5, 1.0) var depth_scale_far := 1.0
## Độ sáng đèn quanh người chơi (1 = như cũ). Bản đồ sáng (tuyết) nên giảm để không loá trắng.
@export_range(0.0, 2.0) var player_light := 1.0
## Nhuộm hình nền + vật trang trí (ban đêm: tối xanh). Nhân vật KHÔNG bị nhuộm → nổi bật trên nền.
## Dùng kèm ambient_color sáng (gần trắng). Trắng = không nhuộm.
@export var scenery_tint := Color.WHITE

@export_group("Màn cuộn ngang (beat'em up)")
## Bật: bản đồ dài theo chiều ngang (size.x = chiều dài màn), camera cuộn theo người chơi và không lùi lại.
## Mỗi đợt quái bắt đầu khi người chơi đi tới encounter_x[i] → khoá màn hình quanh điểm đó tới khi hạ hết.
@export var scroll_stage := false
## Toạ độ x kích hoạt từng đợt (cùng thứ tự với waves).
@export var encounter_x: PackedFloat32Array = []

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
