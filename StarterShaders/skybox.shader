@name: Standard_Skybox
@vertex_layout:
    Position
@textures:
@vertex
    IO(vec3 a_position);
@pass main
    @@interface
        IO(vec3 direction);
    @@vertex_shader
        void main() {
            // 하늘은 위치 이동 없이 카메라의 회전만 따른다.
            vec3 view = mat3(V_Matrix[VIEW_ID]) * mat3(M_Matrix) * a_position;
            vec4 clip = P_Matrix[VIEW_ID] * vec4(view, 1.0);
            gl_Position = vec4(clip.xy, 0.99999 * clip.w, clip.w);
            direction = a_position;
        }
    @@pixel_shader
        uniform highp samplerCube skybox;
        uniform highp samplerCube skyboxNext;
        uniform float skyboxBlend;
        out vec4 outColor;
        void main() {
            vec3 sky = texture(skybox, direction).rgb;
            if (skyboxBlend > 0.0)
                sky = mix(sky, texture(skyboxNext, direction).rgb, skyboxBlend);
            outColor = vec4(sky, 1.0);
        }
