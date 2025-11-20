shader_type canvas_item;

uniform sampler2D screen_texture : hint_screen_texture;
uniform vec4 water_color : source_color;
uniform sampler2D wave_noise;

void fragment() {
    // Generate wave distortion from noise texture and time
    vec2 water_wave = (texture(wave_noise, UV + TIME * 0.1).rg - 0.5) * 0.05;

    // Flip the vertical UV coordinate for reflection + add wave distortion
    vec2 reflected_uv = vec2(UV.x, 1.0 - UV.y) + water_wave;

    // Sample the reflected screen texture with distortion
    vec4 reflected_color = texture(screen_texture, reflected_uv);
    
    // Fade reflection from top to bottom using vertical UV component
    float mix_value = 1.0 - UV.y;

    // Enhance reflection based on brightness of reflected color
    float avg_color = (reflected_color.r + reflected_color.g + reflected_color.b) / 3.0;
    avg_color = pow(avg_color, 1.4);
    
    // Combine fade and brightness, clamping result
    mix_value += avg_color;
    mix_value = clamp(mix_value, 0.0, 0.7);
    
    // Blend the final color with water tint based on mix value
    COLOR = mix(reflected_color, water_color, mix_value);
}
