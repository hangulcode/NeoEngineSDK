@name: Standard_Static_Instanced
@vertex_layout:
    Position
    TexCoord
    Normal
@textures:
    u_texture0: { type: "2d", usage: "albedo" }
@vertex
    IO(vec4 a_position);
    IO(vec2 a_texCoord);
    IO(vec3 a_normal);

    // 보이는 순서와 원래 사본 번호는 다르다. 행렬과 색은 원래 슬롯에서 읽는다.
    layout(std430, binding = 2) readonly buffer Visible { uint u_visibleSlots[]; };
    layout(std430, binding = 1) readonly buffer Instances { vec4 rows[]; };

    // 본 화면과 그림자에 같은 변환을 쓴다.
    vec4 place(out vec3 normal, out vec4 tint) {
        int slot = int(u_visibleSlots[gl_InstanceID]);
        int base = slot * 9;
        vec4 p = a_position;
        vec3 n = a_normal;
        // 위치는 행 세 개, 법선은 역전치 행렬의 열 세 개, 색은 일곱 번째 값이다.
        normal = mat3(rows[base + 3].xyz, rows[base + 4].xyz, rows[base + 5].xyz) * n;
        tint = SrgbToLinear(rows[base + 6]);
        return vec4(dot(rows[base], p), dot(rows[base + 1], p), dot(rows[base + 2], p), 1.0);
    }

@pass main
    @@interface
        IO(vec3 world);
        IO(vec3 normal);
        IO(vec2 uv);
        IO(vec4 color);
    @@vertex_shader
        uniform vec4 u_meshColor;
        void main() {
            vec4 position = place(normal, color);
            color *= u_meshColor;
            world = position.xyz;
            uv = a_texCoord;
            gl_Position = P_Matrix[VIEW_ID] * V_Matrix[VIEW_ID] * position;
        }
    @@pixel_shader
        uniform sampler2D u_texture0;
        #ifdef ENABLE_SHADOW
        uniform highp sampler2DShadow u_texture3;
        #endif
        float sunlight(vec3 n) {
            #ifdef ENABLE_SHADOW
            float range = distance(world, uViewPos);
            if (uShadowStrength <= 0.0 || Num_Cascades < 1 || range > uShadowDist[Num_Cascades - 1]) return 1.0;
            int level = Engine_ShadowCascade(range);
            vec3 offset = n * uShadowBias[level] * (1.0 - max(0.0, dot(n, uInvLightNormal)));
            vec4 light = uLightSpaceMatrices[level] * vec4(world + offset, 1.0);
            vec3 q = light.xyz / light.w * 0.5 + 0.5;
            if (any(lessThan(q, vec3(0.0))) || any(greaterThan(q, vec3(1.0)))) return 1.0;
            // 2×2 아틀라스의 옆 칸이 섞이지 않도록 반 텍셀 안쪽을 읽는다.
            vec2 inset = uShadowAtlasInfo.xy;
            vec2 tile = vec2(level % 2, level / 2);
            vec2 coords = (tile + clamp(q.xy, inset, 1.0 - inset)) * 0.5;
            float lit = texture(u_texture3, vec3(coords, q.z - 0.0003));
            return mix(1.0, lit, uShadowStrength);
            #else
            return 1.0;
            #endif
        }
        out vec4 outColor;
        void main() {
            vec4 base = texture(u_texture0, uv) * color;
            if (base.a < u_alphaCutoff) discard;
            vec3 n = normalize(normal);
            vec3 light = Engine_Lighting(world, n, sunlight(n));
            light += max(vec3(0.0), vec3(0.18) - uLightAmbient.rgb);
            outColor = vec4(base.rgb * light, base.a);
        }

@pass shadow
    @@interface
        IO(vec2 uv);
        IO(float opacity);
    @@vertex_shader
        uniform vec4 u_meshColor;
        void main() {
            vec3 normal;
            vec4 tint;
            vec4 position = place(normal, tint);
            uv = a_texCoord;
            opacity = tint.a * u_meshColor.a;
            gl_Position = P_Matrix[VIEW_ID] * V_Matrix[VIEW_ID] * position;
        }
    @@pixel_shader
        uniform sampler2D u_texture0;
        out vec4 outColor;
        void main() {
            if (u_alphaCutoff > 0.0 && texture(u_texture0, uv).a * opacity < u_alphaCutoff) discard;
            outColor = vec4(gl_FragCoord.zzz, 1.0);
        }
