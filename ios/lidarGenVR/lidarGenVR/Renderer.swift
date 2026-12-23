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
    
    init(device: MTLDevice) {
        self.device = device
        commandQueue = device.makeCommandQueue()!
        super.init()
    }
    
    func mtkView(_ view: MTKView, drawableSizeWillChange size: CGSize) {
        
    }
    
    func draw(in view: MTKView) {
        guard let drawable = view.currentDrawable else { return }
        guard let descriptor = view.currentRenderPassDescriptor else { return }
        guard let buffer = commandQueue.makeCommandBuffer() else { return }
        guard let encoder = buffer.makeRenderCommandEncoder(descriptor: descriptor) else { return }
                encoder.endEncoding()
                buffer.present(drawable)
                buffer.commit()
    }
}
