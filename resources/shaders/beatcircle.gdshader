shader_type canvas_item;

uniform float base_radius : hint_range(0.0, 1.0) = 0.3;
uniform float reaction_offset : hint_range(-0.2, 0.5) = 0.0;
uniform float color_state : hint_range(-1.0, 1.0) = 0.0;
uniform float intensity : hint_range(0.0, 1.0) = 0.0;
uniform float segments : hint_range(4.0, 100.0) = 40.0;
uniform float thickness : hint_range(0.0, 0.2) = 0.05;

uniform vec4 hit_color : source_color = vec4(1.0, 0.9, 0.2, 1.0);      
uniform vec4 near_hit_color : source_color = vec4(1.0, 1.0, 1.0, 1.0); 
uniform vec4 miss_color : source_color = vec4(1.0, 0.1, 0.1, 1.0);     
    
void fragment() {
    vec2 uv = UV - 0.5;
    float dist = length(uv);
    float angle = atan(uv.y, uv.x);
    
    float grid_angle = floor(angle * (segments / 6.28318)) / (segments / 6.28318);
    float block_wave = sin(grid_angle * 10.0 + TIME * 2.0) * (intensity * 0.1);
    float active_radius = base_radius + reaction_offset + block_wave;
    
    float ring_dist = abs(dist - active_radius);
    float mask = (ring_dist < thickness * (0.5 + intensity)) ? 1.0 : 0.0;
    float gap = step(0.05, fract(angle * (segments / 6.28318)));
    
    // Background Gradient
    vec3 color_blue = vec3(0.0, 0.4, 1.0);
    vec3 color_cyan = vec3(0.0, 1.0, 0.9);
    float grad_mix = sin(angle + TIME * 2.0) * 0.5 + 0.5;
    vec3 dynamic_grad = mix(color_blue, color_cyan, grad_mix);
    
    vec3 final_rgb = dynamic_grad;
    
    // FIX: Determine the COLOR TYPE based on a small value window
    // We use a strength variable that only cares about the absolute value
    float strength = abs(color_state);
    
    // Perfect Hit Zone
    if (color_state > 0.6) {
        final_rgb = mix(dynamic_grad, hit_color.rgb, strength);
    } 
    else if (color_state > 0.0) {
        float near_strength = clamp(color_state * 2.0, 0.0, 1.0);
        final_rgb = mix(dynamic_grad, near_hit_color.rgb, near_strength);
    }
    else if (color_state < 0.0) {
        final_rgb = mix(dynamic_grad, miss_color.rgb, strength);
    }
    
    final_rgb *= (1.0 + strength * 0.5);
    COLOR = vec4(final_rgb, mask * gap);
}