#include <metal_stdlib>
using namespace metal;

// 输入顶点结构
struct VertexIn {
    float3 position [[attribute(0)]];
    float4 color [[attribute(1)]];
};

// 输出顶点结构 (必须包含 [[position]])
struct VertexOut {
    float4 position [[position]];
    float4 color;
};

// 顶点着色器函数
vertex VertexOut vertexShader(VertexIn vertexIn [[stage_in]]) {
    VertexOut out;
    out.position = float4(vertexIn.position, 1.0);
    out.color = vertexIn.color;
    return out;
}

// 片段着色器函数
fragment float4 fragmentShader(VertexOut in [[stage_in]]) {
    return in.color;
}