//
//  Renderer.swift
//  MetalTriangle
//

import MetalKit

class Renderer: NSObject {
    var device: MTLDevice!
    var commandQueue: MTLCommandQueue!
    var pipelineState: MTLRenderPipelineState!
    
    // 顶点数据
    let vertices: [Float] = [
        0.0, 0.5, 0.0, 1.0, 0.0, 0.0, 1.0,  // 红色顶点 (顶部)
        -0.5, -0.5, 0.0, 0.0, 1.0, 0.0, 1.0, // 绿色顶点 (左下)
        0.5, -0.5, 0.0, 0.0, 0.0, 1.0, 1.0   // 蓝色顶点 (右下)
    ]
    
    init(device: MTLDevice) {
        self.device = device
        super.init()
        createPipelineState()
        createCommandQueue()
    }
    
    func createCommandQueue() {
        commandQueue = device.makeCommandQueue()
    }
    
    func createPipelineState() {
        // 加载默认库
        guard let library = device.makeDefaultLibrary() else {
            fatalError("Could not create default library")
        }
        
        // 创建顶点着色器函数
        let vertexFunction = library.makeFunction(name: "vertexShader")
        
        // 创建片段着色器函数
        let fragmentFunction = library.makeFunction(name: "fragmentShader")
        
        // 创建渲染管道描述符
        let pipelineDescriptor = MTLRenderPipelineDescriptor()
        pipelineDescriptor.vertexFunction = vertexFunction
        pipelineDescriptor.fragmentFunction = fragmentFunction
        pipelineDescriptor.colorAttachments[0].pixelFormat = .bgra8Unorm
        
        // Define the vertex descriptor
        let vertexDescriptor = MTLVertexDescriptor()
        
        // Position (float3)
        vertexDescriptor.attributes[0].format = .float3
        vertexDescriptor.attributes[0].bufferIndex = 0
        vertexDescriptor.attributes[0].offset = 0
        
        // Color (float4)
        vertexDescriptor.attributes[1].format = .float4
        vertexDescriptor.attributes[1].bufferIndex = 0
        vertexDescriptor.attributes[1].offset = MemoryLayout<Float>.size * 3
        
        // Layout for the buffer
        vertexDescriptor.layouts[0].stride = MemoryLayout<Float>.size * 7
        vertexDescriptor.layouts[0].stepRate = 1
        vertexDescriptor.layouts[0].stepFunction = .perVertex
        
        pipelineDescriptor.vertexDescriptor = vertexDescriptor
        
        // 创建渲染管道状态
        do {
            pipelineState = try device.makeRenderPipelineState(descriptor: pipelineDescriptor)
        } catch {
            fatalError("Could not create pipeline state: \(error)")
        }
    }
}

// MARK: - MTKViewDelegate
extension Renderer: MTKViewDelegate {
    func mtkView(_ view: MTKView, drawableSizeWillChange size: CGSize) {
        // 视图大小改变时的处理
    }
    
    func draw(in view: MTKView) {
        // 获取当前可绘制对象
        guard let drawable = view.currentDrawable,
              let descriptor = view.currentRenderPassDescriptor else {
            return
        }
        
        // 设置清屏颜色为深灰色
        descriptor.colorAttachments[0].clearColor = MTLClearColor(red: 0.1, green: 0.1, blue: 0.1, alpha: 1.0)
        
        // 创建命令缓冲区
        let commandBuffer = commandQueue.makeCommandBuffer()
        
        // 创建渲染命令编码器
        let commandEncoder = commandBuffer?.makeRenderCommandEncoder(descriptor: descriptor)
        
        // 设置渲染管道状态
        commandEncoder?.setRenderPipelineState(pipelineState)
        
        // 设置顶点数据
        commandEncoder?.setVertexBytes(vertices, length: vertices.count * MemoryLayout<Float>.size, index: 0)
        
        // 绘制三角形
        commandEncoder?.drawPrimitives(type: .triangle, vertexStart: 0, vertexCount: 3)
        
        // 结束编码
        commandEncoder?.endEncoding()
        
        // 将可绘制对象添加到命令缓冲区
        commandBuffer?.present(drawable)
        
        // 提交命令缓冲区
        commandBuffer?.commit()
    }
}