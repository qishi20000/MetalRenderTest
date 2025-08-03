# MetalTriangle

这是一个使用 Metal API 在 macOS 上绘制三角形的简单示例项目。

## 要求

- macOS 15.0 或更高版本
- Xcode 16.1 或更高版本

## 构建和运行

1. 在 Xcode 中打开 `MetalTriangle.xcodeproj`
2. 选择目标设备（您的 Mac）
3. 点击 "Run" 按钮或按 `Cmd + R` 编译并运行项目

您应该会看到一个窗口，其中显示一个彩色的三角形（红、绿、蓝三个顶点）。

## 代码结构

- `AppDelegate.swift`: 应用程序委托
- `ViewController.swift`: 视图控制器，设置 MTKView
- `Renderer.swift`: Metal 渲染器，包含绘制逻辑
- `Shaders.metal`: Metal 着色器代码

## 实现说明

该项目演示了使用 Metal 绘制基本图形的核心概念：

1. 创建 MTKView 作为渲染表面
2. 设置 Metal 设备和命令队列
3. 编写顶点和片段着色器
4. 创建渲染管道状态
5. 在每一帧中：
   - 准备渲染通道描述符
   - 创建命令编码器
   - 设置渲染管道状态
   - 设置顶点数据
   - 绘制图元
   - 提交命令缓冲区