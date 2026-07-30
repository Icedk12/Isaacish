shader_type canvas_item;

// Control value: 0.0 = completely clear, 1.0 = completely black screen
uniform float blackness : hint_range(0.0, 1.0) = 0.5;

// Optional: Adjust how soft or sharp the circle edge is
uniform float edge_softness : hint_range(0.001, 0.5) = 0.05;

void fragment() {
    // 1. Center the coordinates around (0.0, 0.0)
    vec2 centered_uv = UV - vec2(0.5);
    
    // 2. Adjust for aspect ratio so the spotlight remains a perfect circle
    float aspect_ratio = SCREEN_PIXEL_SIZE.x / SCREEN_PIXEL_SIZE.y;
    centered_uv.x /= aspect_ratio;
    
    // 3. Calculate distance from the center
    float dist = length(centered_uv);
    
    // 4. Calculate the radius based on the blackness parameter
    // When blackness = 1.0, radius is 0.0 (full black)
    // When blackness = 0.0, radius is large enough to cover the whole screen
    float max_radius = 1.0; 
    float radius = max_radius * (1.0 - blackness);
    
    // 5. Create the smooth circle mask
    float alpha = smoothstep(radius, radius + edge_softness, dist);
    
    // 6. Output black color with calculated alpha transparency
    COLOR = vec4(0.0, 0.0, 0.0, alpha);
}