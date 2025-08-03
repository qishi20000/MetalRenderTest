//
//  ViewController.swift
//  MetalTriangle
//

import Cocoa
import MetalKit

class ViewController: NSViewController {
    
    var mtkView: MTKView!
    var renderer: Renderer!

    override func viewDidLoad() {
        super.viewDidLoad()
        
        // 创建MTKView
        mtkView = MTKView()
        mtkView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(mtkView)
        
        // 设置Auto Layout约束
        NSLayoutConstraint.activate([
            mtkView.topAnchor.constraint(equalTo: view.topAnchor),
            mtkView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            mtkView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            mtkView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
        
        // 设置设备
        mtkView.device = MTLCreateSystemDefaultDevice()
        
        // 检查设备是否支持Metal
        guard let device = mtkView.device else {
            fatalError("Metal is not supported on this device")
        }
        
        // 创建渲染器
        renderer = Renderer(device: device)
        mtkView.delegate = renderer
    }
}