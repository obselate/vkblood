#version 450

layout(location = 0) in vec3 inWorldPos;
layout(location = 1) in vec3 inNormal;
layout(location = 2) in vec3 inColor;

layout(location = 0) out vec4 outFragColor;

void main() {
    vec3 N = normalize(inNormal);
    vec3 L = normalize(vec3(0.55, 0.72, -0.42));
    vec3 V = normalize(vec3(0.0, 0.0, -4.0) - inWorldPos);
    vec3 H = normalize(L + V);
    float diff = max(dot(N, L), 0.0);
    float spec = pow(max(dot(N, H), 0.0), 32.0);
    float rim = pow(1.0 - max(dot(N, V), 0.0), 3.0);
    float band = 0.85 + 0.15 * sin(inWorldPos.x * 12.0 + inWorldPos.y * 12.0);
    vec3 col = inColor * (0.14 + 0.86 * diff) * band + vec3(0.65, 0.72, 0.85) * (spec * 0.65 + rim * 0.25);
    outFragColor = vec4(clamp(col, 0.0, 1.0), 1.0);
}
