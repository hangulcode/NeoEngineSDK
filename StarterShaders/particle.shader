@name: FX_Particle_V2
@vertex_layout:
    Position
    Color
    TexCoord
    TexCoord1
    Normal
@textures:
    u_texture0: { type: "2d", usage: "albedo" }
@vertex
    IO(vec4 a_position);
    IO(vec4 a_color);
    IO(vec4 a_texCoord);
    IO(vec4 a_texCoord1);
    IO(vec4 a_normal);
@pass main
    @@interface
        IO(vec2 uv);
        IO(vec4 tint);
    @@vertex_shader
        vec3 unitOr(vec3 v, vec3 fallback) {
            float d = dot(v,v);
            return d > 0.000001 ? v * inversesqrt(d) : fallback;
        }
        void main() {
            // 입자 한 개당 삼각형 두 개를 펼친다.
            const vec2 corners[6] = vec2[6](vec2(0,0), vec2(1,0), vec2(1,1),
                                            vec2(0,0), vec2(1,1), vec2(0,1));
            vec2 st = corners[gl_VertexID];
            vec3 center = (M_Matrix * vec4(a_position.xyz, 1.0)).xyz;
            mat3 camera = transpose(mat3(V_Matrix[VIEW_ID]));
            vec3 right = camera[0], up = camera[1];
            vec2 size = a_texCoord.xy;
            int mode = int(a_texCoord.w);
            tint = a_color;
            uv = a_texCoord1.xy + vec2(st.x, 1.0 - st.y) * a_texCoord1.zw;
            if (mode == 3) {
                // 리본은 두 끝점을 잇고, 마디마다 지정된 불투명도를 보간한다.
                vec3 end = a_normal.xyz;
                up = unitOr(cross(camera[2], end - center), up);
                center = mix(center, end, st.x) + up * size.x * (st.y - 0.5);
                uv.y = 1.0 - st.y;
                tint.a *= mix(a_texCoord1.y, a_texCoord1.w, st.x);
            } else {
                if (mode == 1) {
                    up = unitOr(mat3(M_Matrix) * a_normal.xyz, up);
                    right = unitOr(cross(up, camera[2]), right);
                    size.y *= a_texCoord.z;
                } else if (mode == 2) {
                    right = vec3(1,0,0);
                    up = vec3(0,0,-1);
                } else if (mode == 4) {
                    up = vec3(0,1,0);
                    right = unitOr(cross(up, camera[2]), vec3(1,0,0));
                }
                float c = cos(a_position.w), s = sin(a_position.w);
                vec2 delta = mat2(c,s,-s,c) * ((st - 0.5) * size);
                center += right * delta.x + up * delta.y;
            }
            gl_Position = P_Matrix[VIEW_ID] * V_Matrix[VIEW_ID] * vec4(center, 1.0);
        }
    @@pixel_shader
        uniform sampler2D u_texture0;
        uniform vec4 u_materialParams[2];
        out vec4 outColor;
        void main() {
            vec4 c = texture(u_texture0, uv) * tint;
            c.rgb *= u_materialParams[0].x;
            if (u_materialParams[0].w == 2.0) c.rgb *= c.a;
            outColor = c;
        }
