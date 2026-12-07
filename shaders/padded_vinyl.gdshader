// Padded vinyl panels. UV spans the full wall, floor or ceiling patch.
shader_type spatial;

instance uniform vec2 panels = vec2(6.0, 4.0);
instance uniform float loft = 0.067;
varying vec2 panel_uv;

float profile(vec2 uv) {
	vec2 p = abs(fract(uv) * 2.0 - 1.0);
	vec2 roll = 1.0 - smoothstep(vec2(0.65), vec2(1.0), p);
	float tuft = exp(-dot(p, p) * 24.0);
	return roll.x * roll.y * (1.0 - 0.42 * tuft);
}

void vertex() {
	panel_uv = UV * panels;
	VERTEX.z += loft * profile(panel_uv);
	// QuadMesh faces +Z, with V increasing towards local -Y.
	float dx = profile(panel_uv + vec2(0.005, 0.0)) - profile(panel_uv - vec2(0.005, 0.0));
	float dy = profile(panel_uv + vec2(0.0, 0.005)) - profile(panel_uv - vec2(0.0, 0.005));
	NORMAL = normalize(vec3(-dx, dy, 0.0075 / max(loft, 0.001)));
}

void fragment() {
	vec2 cell = floor(panel_uv);
	float tone = fract(sin(dot(cell, vec2(12.3, 43.7))) * 2345.7);
	float seam = smoothstep(0.0, 0.15, profile(panel_uv));
	ALBEDO = mix(vec3(0.25, 0.235, 0.19), vec3(0.62, 0.59, 0.48), seam) * (0.96 + 0.04 * tone);
	ROUGHNESS = 0.82;
}
