shader_type spatial;
render_mode blend_mix, depth_draw_opaque, cull_back, diffuse_burley, specular_schlick_ggx;

uniform vec4 tile_color_a : source_color = vec4(0.68, 0.77, 0.75, 1.0);
uniform vec4 tile_color_b : source_color = vec4(0.64, 0.73, 0.72, 1.0);
uniform vec4 grout_color : source_color = vec4(0.45, 0.49, 0.48, 1.0);
uniform float tile_size : hint_range(0.05, 1.0) = 0.20;
uniform float grout_width : hint_range(0.005, 0.15) = 0.045;
uniform float tile_roughness : hint_range(0.05, 1.0) = 0.28;
uniform float grout_roughness : hint_range(0.3, 1.0) = 0.90;

varying vec3 world_pos;
varying vec3 world_normal;

float hash21(vec2 p) {
	p = fract(p * vec2(123.34, 456.21));
	p += dot(p, p + 45.32);
	return fract(p.x * p.y);
}

void vertex() {
	world_pos = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
	world_normal = normalize((MODEL_MATRIX * vec4(NORMAL, 0.0)).xyz);
}

void fragment() {
	vec3 an = abs(world_normal);
	vec2 uv_coord;
	if (an.y >= an.x && an.y >= an.z) {
		uv_coord = world_pos.xz / tile_size;
	} else if (an.x >= an.z) {
		uv_coord = world_pos.zy / tile_size;
	} else {
		uv_coord = world_pos.xy / tile_size;
	}

	vec2 cell_id = floor(uv_coord);
	vec2 cell_uv = fract(uv_coord);

	float half_grout = grout_width * 0.5;
	float edge_x = min(cell_uv.x, 1.0 - cell_uv.x);
	float edge_y = min(cell_uv.y, 1.0 - cell_uv.y);
	float dist_edge = min(edge_x, edge_y);

	float is_tile = smoothstep(half_grout * 0.75, half_grout * 1.35, dist_edge);
	float bevel = smoothstep(half_grout * 1.1, half_grout * 2.8, dist_edge);

	float tone_var = hash21(cell_id);
	vec3 tile_col = mix(tile_color_a.rgb, tile_color_b.rgb, tone_var);
	tile_col *= mix(0.92, 1.0, bevel);

	ALBEDO = mix(grout_color.rgb, tile_col, is_tile);
	ROUGHNESS = mix(grout_roughness, tile_roughness, is_tile);
	METALLIC = 0.0;
	SPECULAR = mix(0.15, 0.55, is_tile);
}
