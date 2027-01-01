@name: Example_Backdrop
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
            // 이미 화면 범위에 맞춘 사각형을 가장 먼 깊이에 놓는다.
            gl_Position = vec4(a_position.xy, 0.9999, 1.0);
            uv = a_texCoord;
        }
    @@pixel_shader
        out vec4 outColor;
        void main() {
            vec2 p = uv - vec2(0.5, 0.42);
            float glow = exp(-9.0 * dot(p, p));
            vec3 color = mix(vec3(0.005, 0.012, 0.035), vec3(0.016, 0.10, 0.16), glow);
            outColor = vec4(color, 1.0);
        }
