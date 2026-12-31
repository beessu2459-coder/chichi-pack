#version 150

#moj_import <minecraft:fog.glsl>

in vec3 Position;
in vec4 Color;
in vec2 UV0;
in ivec2 UV2;

uniform sampler2D Sampler2;

uniform mat4 ModelViewMat;
uniform mat4 ProjMat;
uniform int FogShape;

out float vertexDistance;
out vec4 vertexColor;
out vec2 texCoord0;

void main() {
    vec3 pos = Position;
    ivec3 c = ivec3(round(Color.rgb * 255.0));
    // GUI (orthographic) only: centered boss bar title -> left edge
    if (ProjMat[2][3] == 0.0 && (c == ivec3(254, 252, 251) || c == ivec3(255, 214, 91) || c == ivec3(127, 227, 241) || c == ivec3(255, 139, 125) || c == ivec3(139, 241, 127))) {
        pos.x -= floor(ceil(2.0 / ProjMat[0][0] - 0.01) / 2.0);
    }
    gl_Position = ProjMat * ModelViewMat * vec4(pos, 1.0);

    vertexDistance = fog_distance(Position, FogShape);
    vertexColor = Color * texelFetch(Sampler2, UV2 / 16, 0);
    texCoord0 = UV0;
}
