@name: Standard_Unlit_Texture
@vertex_layout:
    Position
    Color
    TexCoord
@textures:
    u_texture0: { type: "2d", usage: "albedo" }
@vertex
    IO(vec4 a_position);
    IO(vec4 a_color);
    IO(vec2 a_texCoord);
@pass main
    @@interface
        IO(vec2 uv);
        IO(vec4 tint);
    @@vertex_shader
        void main() {
            vec4 world = M_Matrix * a_position;
            gl_Position = P_Matrix[VIEW_ID] * V_Matrix[VIEW_ID] * world;
            uv = a_texCoord;
            tint = a_color;
        }
    @@pixel_shader
        uniform sampler2D u_texture0;
        out vec4 outColor;
        void main() {
            outColor = texture(u_texture0, uv) * tint;
        }
