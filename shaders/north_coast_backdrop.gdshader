shader_type spatial;
render_mode unshaded, cull_disabled, fog_disabled;

// The quad is a distant scenic flat. Heights are measured up from its base.
varying vec2 coast_uv;
uniform vec4 water : source_color = vec4(0.69, 0.52, 0.45, 1.0);
uniform vec4 far_ridge : source_color = vec4(0.62, 0.47, 0.47, 1.0);
uniform vec4 near_ridge : source_color = vec4(0.42, 0.37, 0.38, 1.0);

void vertex() {
	coast_uv = vec2(UV.x, 1.0 - UV.y);
}

void fragment() {
	float x = coast_uv.x;
	float y = coast_uv.y;
	float horizon = 0.43;
	float far_top = horizon + 0.08 + 0.042 * sin(23.0 * x) + 0.02 * sin(57.0 * x);
	float headland = horizon + 0.08 * cos(16.0 * x) + 0.034 * sin(39.0 * x);
	float trees = 0.004 * sin(860.0 * x) + 0.003 * cos(1400.0 * x);
	float near_top = headland + trees;
	vec2 sun_offset = (coast_uv - vec2(0.53, 0.608)) * vec2(180.0, 14.0);
	float sun_distance = length(sun_offset);
	vec3 color = far_ridge.rgb;
	float opacity = 1.0;
	if (y > max(far_top, near_top)) {
		float disc = 1.0 - smoothstep(0.56, 0.64, sun_distance);
		float halo = 0.44 * exp(-sun_distance * 0.58);
		opacity = max(disc, halo);
		color = mix(vec3(1.0, 0.45, 0.16), vec3(1.0, 0.85, 0.55), disc);
	}
	if (y < horizon) {
		float glimmer = 0.015 * sin(y * 240.0 + 1.8 * sin(x * 73.0));
		color = water.rgb * (0.92 + 0.08 * y / horizon + glimmer);
		float shimmer = smoothstep(0.35, 0.92, sin(y * 410.0 + sin(x * 790.0)));
		color += vec3(0.45, 0.22, 0.08) * shimmer * exp(-abs(sun_offset.x) * 1.25);
	}
	if (near_top > horizon && y > horizon - 0.018 && y < near_top) {
		color = near_ridge.rgb;
	}
	ALBEDO = color;
	ALPHA = opacity;
}
