shader_type canvas_item;

uniform float fade_white = 0.0f;

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	COLOR.r = mix(COLOR.r, 1., fade_white);
	COLOR.g = mix(COLOR.g, 1., fade_white);
	COLOR.b = mix(COLOR.b, 1., fade_white);
	// Called for every pixel the material is visible on.
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
