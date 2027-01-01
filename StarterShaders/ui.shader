@name: Unlit_Color_Texture_Gray
@vertex_layout:
    Position
    Color
    TexCoord
@textures:
    u_texture0: { type: "2d", usage: "albedo" }
@vertex
    IO(vec4 a_position);
    IO(vec2 a_texCoord);
    IO(vec4 a_color);
@pass main
    @@interface
        IO(vec2 uv);
        IO(vec4 tint);
    @@vertex_shader
        void main() {
            gl_Position = P_Matrix[VIEW_ID] * V_Matrix[VIEW_ID] * M_Matrix * a_position;
            uv = a_texCoord;
            tint = a_color;
        }
    @@pixel_shader
        uniform sampler2D u_texture0;
        uniform vec4 u_materialParams[1];
        out vec4 outColor;
        void main() {
            vec4 c = texture(u_texture0, uv) * tint;
            if (c.a < u_alphaCutoff) discard;
            if (u_materialParams[0].y > 0.5)
                c.rgb = vec3(dot(c.rgb, vec3(0.2126, 0.7152, 0.0722)));
            outColor = c;
        }
