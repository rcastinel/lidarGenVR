//
//  Renderer.swift
//  lidarGenVR
//
//  Created by Roméo Castinel on 23/12/2026.
//
import MetalKit

class Renderer: NSObject,MTKViewDelegate {
    let device: MTLDevice
    let commandQueue: MTLCommandQueue
    let vertexBuffer: MTLBuffer
    let pipelineState: MTLRenderPipelineState
    
    init(device: MTLDevice) {
        self.device = device
        commandQueue = device.makeCommandQueue()!
        let positions = [SIMD2<Float>(0, 0), SIMD2<Float>(-0.5, 0.5), SIMD2<Float>(0.5, 0.5)]
        vertexBuffer = device.makeBuffer(bytes: positions, length: MemoryLayout<SIMD2<Float>>.stride * positions.count, options: [])!
        let library = device.makeDefaultLibrary()!
        let vertexFunction = library.makeFunction(name: "vertexMain")
        let fragmentFunction = library.makeFunction(name: "fragmentMain")
        let pipelineDescriptor = MTLRenderPipelineDescriptor()
        pipelineDescriptor.vertexFunction = vertexFunction
        pipelineDescriptor.fragmentFunction = fragmentFunction
        pipelineDescriptor.colorAttachments[0].pixelFormat = .bgra8Unorm
        pipelineState = try! device.makeRenderPipelineState(descriptor: pipelineDescriptor)
        super.init()
    }
    
    func mtkView(_ view: MTKView, drawableSizeWillChange size: CGSize) {
        
    }
    
    func draw(in view: MTKView) {
        guard let drawable = view.currentDrawable else { return }
        guard let descriptor = view.currentRenderPassDescriptor else { return }
        guard let buffer = commandQueue.makeCommandBuffer() else { return }
        guard let encoder = buffer.makeRenderCommandEncoder(descriptor: descriptor) else { return }
        encoder.setRenderPipelineState(self.pipelineState)
        encoder.setVertexBuffer(self.vertexBuffer, offset: 0, index: 0)
        encoder.drawPrimitives(type: .triangle, vertexStart: 0, vertexCount: 3)
        encoder.endEncoding()
        buffer.present(drawable)
        buffer.commit()
    }
}
