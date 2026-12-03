precision mediump float;

varying vec2 v_vTexcoord;
varying vec4 v_vColour;

uniform float u_progress;
uniform float u_blur;
uniform vec2 u_resolution;
uniform vec2 u_center;

void main() {
    vec2 texel = vec2(1.0 / u_resolution.x, 1.0 / u_resolution.y) * u_blur;
    vec4 blurred = texture2D(gm_BaseTexture, v_vTexcoord) * 0.25;
    blurred += texture2D(gm_BaseTexture, v_vTexcoord + vec2(texel.x, 0.0)) * 0.125;
    blurred += texture2D(gm_BaseTexture, v_vTexcoord - vec2(texel.x, 0.0)) * 0.125;
    blurred += texture2D(gm_BaseTexture, v_vTexcoord + vec2(0.0, texel.y)) * 0.125;
    blurred += texture2D(gm_BaseTexture, v_vTexcoord - vec2(0.0, texel.y)) * 0.125;
    blurred += texture2D(gm_BaseTexture, v_vTexcoord + texel) * 0.0625;
    blurred += texture2D(gm_BaseTexture, v_vTexcoord - texel) * 0.0625;
    blurred += texture2D(gm_BaseTexture, v_vTexcoord + vec2(texel.x, -texel.y)) * 0.0625;
    blurred += texture2D(gm_BaseTexture, v_vTexcoord + vec2(-texel.x, texel.y)) * 0.0625;

    float edge = 8.0;
    vec2 farthest_corner = max(u_center, vec2(1.0) - u_center) * u_resolution;
    float max_radius = length(farthest_corner);
    float radius = u_progress * (max_radius + edge * 2.0) - edge;
    float distance_from_center = length((v_vTexcoord - u_center) * u_resolution);
    float reveal = 1.0 - smoothstep(radius - edge, radius + edge, distance_from_center);

    vec3 output_colour = mix(vec3(0.0), blurred.rgb, reveal);
    gl_FragColor = vec4(output_colour, 1.0) * v_vColour;
}
