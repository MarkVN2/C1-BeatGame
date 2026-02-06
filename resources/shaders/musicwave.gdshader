shader_type canvas_item;

uniform float intensity : hint_range(0.0, 1.0) = 0.0;
uniform float bar_count : hint_range(5.0, 50.0) = 20.0;
uniform vec3 color_top : source_color = vec3(0.0, 0.4, 1.0); 
uniform vec3 color_bottom : source_color =vec3(0.0, 1.0, 0.8); 

float hash(float x) {
    return fract(sin(x * 123.456) * 456.789);
}

void fragment() {
    float bar_id = floor(UV.x * bar_count);
    float bar_x = fract(UV.x * bar_count);
    
    float random_offset = hash(bar_id);
    float height = (intensity * 0.7) + (sin(TIME * 10.0 * random_offset) * intensity * 0.3);
    height = clamp(height, 0.05, 1.0); // Keep a little bit visible even when quiet
    
    float gap = 0.2;
    float bar_mask = step(gap, bar_x) * step(bar_x, 1.0 - gap);
    
    float vertical_grid = step(0.15, fract(UV.y * 15.0));
    
    float is_visible = step(1.0 - height, 1.0 - UV.y);
    
    vec3 color = mix(color_bottom, color_top, 1.0 - UV.y);
    
    float final_alpha = bar_mask * is_visible * vertical_grid;
    COLOR = vec4(color, final_alpha);
}