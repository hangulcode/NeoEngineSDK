@name: Example_Crystal
@vertex_layout:
    Position
    TexCoord
    Normal
@params: { Tint: 0, Rim: 4 }
@textures:
@vertex
    IO(vec4 a_position);
    IO(vec3 a_normal);
@pass main
    @@interface
        IO(vec3 worldNormal);
        IO(vec3 eye);
        IO(float height);
    @@vertex_shader
        void main() {
            vec4 world = M_Matrix * a_position;
            gl_Position = P_Matrix[VIEW_ID] * V_Matrix[VIEW_ID] * world;
            worldNormal = N_Matrix * a_normal;
            eye = uViewPos - world.xyz;
            height = a_position.y;
        }
    @@pixel_shader
        uniform vec4 u_materialParams[2];
        out vec4 outColor;
        void main() {
            vec3 n = normalize(worldNormal);
            vec3 v = normalize(eye);
            vec3 tint = u_materialParams[0].rgb;
            float rim = u_materialParams[1].x;

            // 빛이 오는 방향과 표면 법선은 모두 월드 공간이다.
            float diffuse = max(dot(n, uInvLightNormal), 0.0);
            vec3 direct = uLightColor * uLightIntensity * diffuse;
            float edge = pow(1.0 - clamp(dot(n, v), 0.0, 1.0), 3.0);
            vec3 base = mix(tint.bgr * 0.32, tint, smoothstep(-1.4, 0.5, height));
            outColor = vec4(base * (0.25 + direct) + rim * edge, 1.0);
        }
