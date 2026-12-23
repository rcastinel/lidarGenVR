//
//  MetalView.swift
//  lidarGenVR
//
//  Created by Roméo Castinel on 23/12/2026.
//

import SwiftUI
import MetalKit

struct MetalView: UIViewRepresentable {
    func makeCoordinator() -> Renderer {
        let renderer = Renderer(device: MTLCreateSystemDefaultDevice()!)
        return renderer
    }
    
    func makeUIView(context: Context) -> MTKView {
        let myView: MTKView = MTKView()
        myView.device = context.coordinator.device
        myView.clearColor = MTLClearColor(red:1,green:0,blue:0,alpha:1)
        myView.delegate = context.coordinator
        return myView
    }
    
    func updateUIView(_ uiView: MTKView, context: Context) {
        
    }
}
