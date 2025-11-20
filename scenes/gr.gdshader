shader_type canvas_item;

uniform sampler2D screen_texture : hint_screen_texture;
uniform vec4 water_color : source_color;
uniform sampler2D wave_noise;

void fragment() {
    // Create wave distortion using noise texture and time
    vec2 water_wave = (texture(wave_noise, UV + TIME * 0.1).rg - 0.5) * 0.05;

    // Calculate reflected UV by flipping vertically and adding wave distortion
    vec2 reflected_uv = vec2(UV.x, 1.0 - UV.y) + water_wave;

    // Sample the screen texture at the distorted reflection UV
    vec4 reflected_color = texture(screen_texture, reflected_uv);
    
    // Compute mix value based on vertical position to fade reflection near bottom
    float mix_value = 1.0 - UV.y;

    // Calculate average brightness and enhance it slightly for better effect
    float avg_color = (reflected_color.r + reflected_color.g + reflected_color.b) / 3.0;
    avg_color = pow(avg_color, 1.4);
    
    // Mix value includes brightness factor and clamp between 0 and 0.7
    mix_value += avg_color;
    mix_value = clamp(mix_value, 0.0, 0.7);
    
    // Final color is a blend of the reflected color and water tint
    COLOR = mix(reflected_color, water_color, mix_value);
}
