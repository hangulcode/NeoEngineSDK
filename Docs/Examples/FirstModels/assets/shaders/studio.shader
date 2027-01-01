@name: Example_Studio
@vertex_layout:
    Position
    TexCoord
@textures:
@vertex
    IO(vec4 a_position);
    IO(vec2 a_texCoord);
@pass main
    @@interface
        IO(vec2 uv);
    @@vertex_shader
        void main() {
            gl_Position = vec4(a_position.xy, 0.9999, 1.0);
            uv = a_texCoord;
        }
    @@pixel_shader
        out vec4 outColor;
        void main() {
            vec2 p = (uv - vec2(0.5, 0.38)) * vec2(1.5, 1.0);
            float glow = exp(-4.6 * dot(p,p));
            vec3 shade = vec3(0.008,0.009,0.032) + glow * vec3(0.045,0.094,0.15);
            float floorGlow = exp(-25.0 * abs(uv.y - 0.84));
            outColor = vec4(shade + vec3(0.04,0.025,0.048) * floorGlow, 1.0);
        }
