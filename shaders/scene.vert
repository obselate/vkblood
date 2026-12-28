#version 450

layout(push_constant) uniform Push {
    vec4 pos_scale;   // xyz = translation, w = scale
    vec4 rot_time;    // x = yaw, y = pitch, z = roll, w = seed
    vec4 color_tint;  // rgb = tint, w = mix
    vec4 cam;         // x = aspect, y = z_offset, z = fov_scale, w = unused
} pc;

layout(location = 0) in vec3 inPos;
layout(location = 1) in vec3 inNormal;
layout(location = 2) in vec3 inColor;

layout(location = 0) out vec3 outWorldPos;
layout(location = 1) out vec3 outNormal;
layout(location = 2) out vec3 outColor;

mat3 rotY(float a) {
    float c = cos(a);
    float s = sin(a);
    return mat3(c, 0.0, -s, 0.0, 1.0, 0.0, s, 0.0, c);
}

mat3 rotX(float a) {
    float c = cos(a);
    float s = sin(a);
    return mat3(1.0, 0.0, 0.0, 0.0, c, s, 0.0, -s, c);
}

void main() {
    mat3 r = rotY(pc.rot_time.x) * rotX(pc.rot_time.y);
    vec3 wp = r * (inPos * pc.pos_scale.w) + pc.pos_scale.xyz;
    vec3 wn = normalize(r * inNormal);
    float z = wp.z + pc.cam.y;
    float f = pc.cam.z;
    float inv_z = 1.0 / max(z, 0.2);
    gl_Position = vec4(wp.x * f / pc.cam.x * inv_z, wp.y * f * inv_z, (z - 0.2) / 30.0, 1.0);
    outWorldPos = wp;
    outNormal = wn;
    outColor = mix(inColor, pc.color_tint.rgb, pc.color_tint.w);
}
