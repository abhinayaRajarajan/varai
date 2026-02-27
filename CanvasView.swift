//
//  CanvasView.swift
//  Varai
//
//  Created by Abhinaya Rajarajan on 26/02/26.
//

import SwiftUI
import PencilKit

struct CanvasView: UIViewRepresentable {
    
    @Binding var clearTrigger: Bool
    var onCanvasReady: ((PKCanvasView) -> Void)? = nil
    
    private let canvasView = PKCanvasView()
    
    func makeUIView(context: Context) -> PKCanvasView {
        canvasView.drawingPolicy = .anyInput
        canvasView.backgroundColor = .clear
        
        // Set default tool
        canvasView.tool = PKInkingTool(.pen, color: UIColor(red: 0, green: 0, blue: 0, alpha: 0.8), width: 8)
        
        // Expose canvas instance upward
        onCanvasReady?(canvasView)
        
        return canvasView
    }
    
    func updateUIView(_ uiView: PKCanvasView, context: Context) {
        
        uiView.tool = PKInkingTool(.pen, color: UIColor(red: 0, green: 0, blue: 0, alpha: 0.8), width: 8)
        
        if clearTrigger {
            uiView.drawing = PKDrawing()
            DispatchQueue.main.async {
                clearTrigger = false
            }
        }
    }
}

