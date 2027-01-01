@name: Standard_Unlit_Color
@vertex_layout:
    Position
    Color
@textures:
@vertex
    IO(vec4 a_position);
    IO(vec4 a_color);
@pass main
    @@interface
        IO(vec4 tint);
    @@vertex_shader
        void main() {
            gl_Position = P_Matrix[VIEW_ID] * V_Matrix[VIEW_ID] * M_Matrix * a_position;
            tint = a_color;
        }
    @@pixel_shader
        out vec4 outColor;
        void main() {
            outColor = tint;
        }
