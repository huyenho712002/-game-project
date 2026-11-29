shader_type canvas_item;
// Viền 1 điểm ảnh (theo pixel của ảnh gốc) + ánh viền (rim light) cho nhân vật/quái — tách nhân vật khỏi nền.
// Nhân vật phóng ×2 → viền = 2 điểm màn hình, khớp lưới pixel của nền.
// Giữ màu modulate (nháy trắng khi trúng đòn, mờ dần khi chết) qua varying v_modulate.

uniform vec4 outline_color : source_color = vec4(0.02, 0.02, 0.05, 1.0);
// Màu ánh trăng hắt lên mép trên/mép bên của nhân vật.
uniform vec4 rim_color : source_color = vec4(0.62, 0.82, 1.0, 1.0);
uniform float rim_strength : hint_range(0.0, 1.0) = 0.45;
// Nâng sáng chung (art gốc rất tối trên nền tuyết).
uniform float lift : hint_range(0.0, 0.5) = 0.10;

varying vec4 v_modulate;

void vertex() {
	v_modulate = COLOR;
}

void fragment() {
	vec2 px = TEXTURE_PIXEL_SIZE;
	vec4 c = texture(TEXTURE, UV);
	float l = texture(TEXTURE, UV + vec2(-px.x, 0.0)).a;
	float r = texture(TEXTURE, UV + vec2(px.x, 0.0)).a;
	float u = texture(TEXTURE, UV + vec2(0.0, -px.y)).a;
	float d = texture(TEXTURE, UV + vec2(0.0, px.y)).a;
	if (c.a < 0.5) {
		float n = max(max(l, r), max(u, d));
		COLOR = n > 0.5 ? vec4(outline_color.rgb, outline_color.a * v_modulate.a) : vec4(0.0);
	} else {
		// Mép trên sáng nhất (trăng trên cao), hai mép bên sáng vừa.
		float top = 1.0 - step(0.5, u);
		float side = (1.0 - step(0.5, l)) + (1.0 - step(0.5, r));
		float rim = clamp(top + side * 0.5, 0.0, 1.0) * rim_strength;
		vec3 col = c.rgb + lift * (vec3(1.0) - c.rgb) * 0.5;
		col = mix(col, rim_color.rgb, rim);
		COLOR = vec4(col, c.a) * v_modulate;
	}
}
