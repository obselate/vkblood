#version 450

struct Inst {
    vec4 pos_scale;
    vec4 color_phase;
};

layout(std430, binding = 0) readonly buffer Instances {
    Inst items[];
};

layout(location = 0) out vec3 outWorldPos;
layout(location = 1) out vec3 outNormal;
layout(location = 2) out vec3 outColor;

const vec2 QUAD[6] = vec2[6](
    vec2(-1.0, -1.0), vec2(1.0, -1.0), vec2(1.0, 1.0),
    vec2(-1.0, -1.0), vec2(1.0, 1.0), vec2(-1.0, 1.0)
);

void main() {
    Inst it = items[gl_InstanceIndex];
    vec2 q = QUAD[gl_VertexIndex];
    float ang = it.color_phase.w * 2.5;
    float c = cos(ang);
    float s = sin(ang);
    vec2 r = vec2(q.x * c - q.y * s, q.x * s + q.y * c) * it.pos_scale.w;
    vec3 p = vec3(it.pos_scale.x + r.x, it.pos_scale.y + r.y, it.pos_scale.z);
    gl_Position = vec4(p.x, p.y, p.z, 1.0);
    outWorldPos = p;
    outNormal = normalize(vec3(q.x * 0.5, q.y * 0.5, -1.0));
    outColor = it.color_phase.rgb;
}
