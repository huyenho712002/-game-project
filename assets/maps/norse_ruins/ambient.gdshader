shader_type canvas_item;

// Ambient motion over one static pixel art background layer. Effects are snapped to the texture's pixel grid
// and posterized so they stay pixel art. All motion is driven by TIME, so it loops forever without seams.
uniform sampler2D glow_cold : filter_nearest;
uniform sampler2D glow_warm : filter_nearest;
uniform float aurora_strength = 0.0;
uniform float aurora_bottom = 0.6;       // aurora fades out at this height (0 = top, 1 = bottom)
uniform vec4 aurora_a : source_color = vec4(0.25, 1.0, 0.6, 1.0);
uniform vec4 aurora_b : source_color = vec4(0.55, 0.35, 1.0, 1.0);
uniform float fog_strength = 0.0;
uniform vec4 fog_color : source_color = vec4(0.70, 0.80, 0.95, 1.0);
uniform float rune_strength = 0.55;
uniform float torch_strength = 0.45;
uniform float lightning = 0.0;           // set by lightning.gd
uniform float levels = 24.0;
// Màn cuộn ngang: bỏ lề px mỗi bên của ảnh (lề kéo giãn dành cho parallax) khi lặp soi gương. 0 = không lặp.
uniform float tile_margin = 0.0;             // posterize steps per channel

float hash(vec2 p) {
	return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453);
}

float noise(vec2 p) {
	vec2 i = floor(p);
	vec2 f = fract(p);
	f = f * f * (3.0 - 2.0 * f);
	return mix(mix(hash(i), hash(i + vec2(1.0, 0.0)), f.x), mix(hash(i + vec2(0.0, 1.0)), hash(i + vec2(1.0, 1.0)), f.x), f.y);
}

float fbm(vec2 p) {
	float v = 0.0;
	float a = 0.5;
	for (int i = 0; i < 4; i++) {
		v += a * noise(p);
		p *= 2.0;
		a *= 0.5;
	}
	return v;
}

varying vec4 v_modulate;

void vertex() {
	v_modulate = COLOR;  // màu nhuộm (modulate) của node
}

void fragment() {
	vec2 uv = (floor(UV / TEXTURE_PIXEL_SIZE) + 0.5) * TEXTURE_PIXEL_SIZE;
	// Màn cuộn ngang: Sprite2D dùng region rộng hơn ảnh (UV.x > 1) → lặp ảnh kiểu soi gương (ảnh, ảnh lật, ảnh...)
	// để chỗ nối liền mạch. tuv = toạ độ đã gập dùng để đọc ảnh + ảnh phát sáng; uv giữ nguyên cho hiệu ứng (cực quang, sương).
	float tex_w = 1.0 / TEXTURE_PIXEL_SIZE.x;
	float inner = tex_w - 2.0 * tile_margin;
	float t_tile = (uv.x * tex_w - tile_margin) / inner;
	float fold = 1.0 - abs(mod(t_tile, 2.0) - 1.0);
	vec2 tuv = vec2((tile_margin + fold * inner) / tex_w, uv.y);
	vec4 base = texture(TEXTURE, tuv);
	vec3 col = base.rgb;
	float t = TIME;

	float sky = smoothstep(aurora_bottom, 0.0, uv.y);
	float shade = fbm(vec2(uv.x * 3.0 + t * 0.03, uv.y * 6.0 - t * 0.05));
	float curtain = smoothstep(0.45, 0.75, fbm(vec2(uv.x * 8.0 + shade * 2.0 - t * 0.04, t * 0.02)));
	col += mix(aurora_a.rgb, aurora_b.rgb, shade) * curtain * sky * aurora_strength * (0.7 + 0.3 * sin(t * 0.5 + uv.x * 4.0));

	// Depth fog drifting over the farther layers.
	float fog = fbm(vec2(uv.x * 4.0 - t * 0.02, uv.y * 10.0 + t * 0.01));
	col = mix(col, fog_color.rgb, fog * fog_strength);

	float pulse = 0.55 + 0.45 * sin(t * 1.6 + uv.x * 23.0 + uv.y * 7.0);
	float flicker = 0.55 + 0.45 * noise(vec2(t * 9.0, floor(uv.x * 60.0)));
	col += vec3(0.30, 0.75, 1.0) * texture(glow_cold, tuv).r * pulse * rune_strength;
	col += vec3(1.0, 0.55, 0.20) * texture(glow_warm, tuv).r * flicker * torch_strength;

	col += vec3(0.60, 0.70, 1.0) * lightning;

	col = floor(col * levels + 0.5) / levels;
	COLOR = vec4(col, base.a) * v_modulate;  // giữ modulate (ArenaData.scenery_tint nhuộm đêm cho nền)
}
