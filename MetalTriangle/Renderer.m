//
//  Renderer.m
//  MetalTriangle
//

#import "Renderer.h"

@interface Renderer()

@property (nonatomic, strong) NSArray *vertices;

@end

@implementation Renderer

- (instancetype)initWithDevice:(id<MTLDevice>)device {
    self = [super init];
    if (self) {
        _device = device;
        [self createPipelineState];
        [self createCommandQueue];
        
        // 顶点数据
        _vertices = @[
            @0.0, @0.5, @0.0, @1.0, @0.0, @0.0, @1.0,     // 红色顶点 (顶部)
            @-0.5, @-0.5, @0.0, @0.0, @1.0, @0.0, @1.0,   // 绿色顶点 (左下)
            @0.5, @-0.5, @0.0, @0.0, @0.0, @1.0, @1.0     // 蓝色顶点 (右下)
        ];
    }
    return self;
}

- (void)createCommandQueue {
    _commandQueue = [self.device newCommandQueue];
}

- (void)createPipelineState {
    // 加载默认库
    id<MTLLibrary> library = [self.device newDefaultLibrary];
    if (library == nil) {
        NSLog(@"Could not create default library");
        exit(1);
    }
    
    // 创建顶点着色器函数
    id<MTLFunction> vertexFunction = [library newFunctionWithName:@"vertexShader"];
    
    // 创建片段着色器函数
    id<MTLFunction> fragmentFunction = [library newFunctionWithName:@"fragmentShader"];
    
    // 创建渲染管道描述符
    MTLRenderPipelineDescriptor *pipelineDescriptor = [[MTLRenderPipelineDescriptor alloc] init];
    pipelineDescriptor.vertexFunction = vertexFunction;
    pipelineDescriptor.fragmentFunction = fragmentFunction;
    pipelineDescriptor.colorAttachments[0].pixelFormat = MTLPixelFormatBGRA8Unorm;
    
    // Define the vertex descriptor
    MTLVertexDescriptor *vertexDescriptor = [[MTLVertexDescriptor alloc] init];
    
    // Position (float3)
    vertexDescriptor.attributes[0].format = MTLVertexFormatFloat3;
    vertexDescriptor.attributes[0].bufferIndex = 0;
    vertexDescriptor.attributes[0].offset = 0;
    
    // Color (float4)
    vertexDescriptor.attributes[1].format = MTLVertexFormatFloat4;
    vertexDescriptor.attributes[1].bufferIndex = 0;
    vertexDescriptor.attributes[1].offset = sizeof(float) * 3;
    
    // Layout for the buffer
    vertexDescriptor.layouts[0].stride = sizeof(float) * 7;
    vertexDescriptor.layouts[0].stepRate = 1;
    vertexDescriptor.layouts[0].stepFunction = MTLVertexStepFunctionPerVertex;
    
    pipelineDescriptor.vertexDescriptor = vertexDescriptor;
    
    // 创建渲染管道状态
    NSError *error = nil;
    _pipelineState = [self.device newRenderPipelineStateWithDescriptor:pipelineDescriptor error:&error];
    if (error != nil) {
        NSLog(@"Could not create pipeline state: %@", error);
        exit(1);
    }
}

#pragma mark - MTKViewDelegate

- (void)mtkView:(MTKView *)view drawableSizeWillChange:(CGSize)size {
    // 视图大小改变时的处理
}

- (void)drawInMTKView:(MTKView *)view {
    // 获取当前可绘制对象
    id<CAMetalDrawable> drawable = view.currentDrawable;
    MTLRenderPassDescriptor *descriptor = view.currentRenderPassDescriptor;
    
    if (drawable == nil || descriptor == nil) {
        return;
    }
    
    // 设置清屏颜色为深灰色
    descriptor.colorAttachments[0].clearColor = MTLClearColorMake(0.1, 0.1, 0.1, 1.0);
    
    // 创建命令缓冲区
    id<MTLCommandBuffer> commandBuffer = [self.commandQueue commandBuffer];
    
    // 创建渲染命令编码器
    id<MTLRenderCommandEncoder> commandEncoder = [commandBuffer renderCommandEncoderWithDescriptor:descriptor];
    
    // 设置渲染管道状态
    [commandEncoder setRenderPipelineState:self.pipelineState];
    
    // 将 NSArray 转换为 float 数组
    NSUInteger vertexCount = [self.vertices count];
    float *vertexData = malloc(vertexCount * sizeof(float));
    for (NSUInteger i = 0; i < vertexCount; i++) {
        vertexData[i] = [self.vertices[i] floatValue];
    }
    
    // 设置顶点数据
    [commandEncoder setVertexBytes:vertexData length:vertexCount * sizeof(float) atIndex:0];
    
    // 绘制三角形
    [commandEncoder drawPrimitives:MTLPrimitiveTypeTriangle vertexStart:0 vertexCount:3];
    
    // 结束编码
    [commandEncoder endEncoding];
    
    // 将可绘制对象添加到命令缓冲区
    [commandBuffer presentDrawable:drawable];
    
    // 提交命令缓冲区
    [commandBuffer commit];
    
    // 释放内存
    free(vertexData);
}

@end