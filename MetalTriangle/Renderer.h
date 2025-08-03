//
//  Renderer.h
//  MetalTriangle
//

#import <MetalKit/MetalKit.h>

@interface Renderer : NSObject<MTKViewDelegate>

@property (nonatomic, strong) id<MTLDevice> device;
@property (nonatomic, strong) id<MTLCommandQueue> commandQueue;
@property (nonatomic, strong) id<MTLRenderPipelineState> pipelineState;

- (instancetype)initWithDevice:(id<MTLDevice>)device;

@end