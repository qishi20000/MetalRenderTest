//
//  ViewController.h
//  MetalTriangle
//

#import <Cocoa/Cocoa.h>
#import <MetalKit/MetalKit.h>
#import "Renderer.h"

@interface ViewController : NSViewController

@property (nonatomic, strong) MTKView *mtkView;
@property (nonatomic, strong) Renderer *renderer;

@end