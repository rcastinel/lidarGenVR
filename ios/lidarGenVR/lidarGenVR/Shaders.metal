//
//  Shaders.metal
//  lidarGenVR
//
//  Created by Roméo Castinel on 23/12/2026.
//

#include <metal_stdlib>
using namespace metal;

vertex float4 vertexMain(const device float2* positions [[buffer(0)]], uint id [[vertex_id]]) {
    return float4(positions[id], 0, 1);
}

fragment float4 fragmentMain() {
    return float4(0, 1, 0, 1);
}
