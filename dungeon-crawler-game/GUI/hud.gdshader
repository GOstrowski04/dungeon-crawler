shader_type canvas_item;
uniform float fill : hint_range(0.0, 1.0) = 0.8;
uniform float amplitude : hint_range(0.0, 0.2) = 0.02;
uniform float frequency : hint_range(0.0, 50.0) = 10.0;
uniform float speed : hint_range(0.0, 10.0) = 2;
uniform vec4 color: source_color = vec4(0.247, 0.180, 1.0, 1.0);
void fragment() {
	float surface = 1.0 - fill + sin(UV.x * frequency + TIME * speed)*amplitude;
	COLOR = color;
	if (UV.y < surface) {
	COLOR.a = 0.0;
}
}
