shader_type spatial;
render_mode blend_mix, depth_draw_opaque, cull_disabled, diffuse_burley, specular_schlick_ggx;

uniform vec4 curtain_color : source_color = vec4(0.88, 0.91, 0.89, 1.0);
uniform vec4 fold_tint : source_color = vec4(0.76, 0.81, 0.79, 1.0);
uniform float curtain_alpha : hint_range(0.2, 1.0) = 0.84;
uniform float pleat_freq : hint_range(5.0, 60.0) = 32.0;
uniform float pleat_depth : hint_range(0.005, 0.08) = 0.032;
uniform float sway_speed : hint_range(0.0, 4.0) = 1.15;
uniform float sway_amount : hint_range(0.0, 0.05) = 0.014;
uniform float phase_offset = 0.0;

varying float v_fold;
varying float v_hang;

void vertex() {
	float hang = clamp(UV.y, 0.0, 1.0);
	v_hang = hang;

	float phase = VERTEX.x * pleat_freq + phase_offset;
	float amp = pleat_depth * mix(0.65, 1.05, hang);
	float pleat = sin(phase) * amp;
	float micro_wave = sin(VERTEX.x * (pleat_freq * 0.45) - TIME * (sway_speed * 0.7) + hang * 2.2) * (sway_amount * 0.55) * hang;
	float draft = sin(TIME * sway_speed + VERTEX.x * 2.4 + phase_offset) * sway_amount * hang * hang;

	VERTEX.y += pleat + micro_wave + draft;
	v_fold = sin(phase) * 0.5 + 0.5;

	float d_pleat = cos(phase) * pleat_freq * amp;
	NORMAL = normalize(vec3(-d_pleat, 1.0, 0.0));
}

void fragment() {
	// Subtle darker top header band & bottom weighted hem
	float top_band = 1.0 - smoothstep(0.03, 0.06, v_hang);
	float bottom_hem = smoothstep(0.955, 0.985, v_hang);
	vec3 base_col = mix(fold_tint.rgb, curtain_color.rgb, v_fold);
	base_col *= mix(1.0, 0.92, top_band * 0.7 + bottom_hem * 0.5);

	ALBEDO = base_col;
	ROUGHNESS = mix(0.58, 0.46, v_fold);
	METALLIC = 0.0;
	SPECULAR = 0.35;
	ALPHA = clamp(curtain_alpha + top_band * 0.1 + bottom_hem * 0.08, 0.0, 0.96);
}
