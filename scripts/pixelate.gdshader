shader_type canvas_item;

uniform sampler2D screen_texture : hint_screen_texture, filter_nearest, repeat_disable;
uniform int pixel_size : hint_range(1, 64) = 8;

void fragment() {
	float size = float(max(pixel_size, 1));
	vec2 block = floor(FRAGCOORD.xy / size);
	vec2 center_pixel = (block + 0.5) * size;
	vec2 uv = center_pixel * SCREEN_PIXEL_SIZE;
	COLOR = textureLod(screen_texture, uv, 0.0);
}