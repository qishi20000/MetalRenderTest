//
//  ViewController.m
//  MetalTriangle
//

#import "ViewController.h"
#import "Renderer.h"

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    
    // 创建MTKView
    self.mtkView = [[MTKView alloc] init];
    self.mtkView.translatesAutoresizingMaskIntoConstraints = NO;
    [self.view addSubview:self.mtkView];
    
    // 设置Auto Layout约束
    [NSLayoutConstraint activateConstraints:@[
        [self.mtkView.topAnchor constraintEqualToAnchor:self.view.topAnchor],
        [self.mtkView.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.mtkView.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.mtkView.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor]
    ]];
    
    // 设置设备
    self.mtkView.device = MTLCreateSystemDefaultDevice();
    
    // 检查设备是否支持Metal
    if (self.mtkView.device == nil) {
        NSAlert *alert = [[NSAlert alloc] init];
        [alert setMessageText:@"Metal is not supported on this device"];
        [alert runModal];
        exit(1);
    }
    
    // 创建渲染器
    self.renderer = [[Renderer alloc] initWithDevice:self.mtkView.device];
    self.mtkView.delegate = self.renderer;
}

@end