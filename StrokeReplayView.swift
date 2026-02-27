//
//  StrokeReplayView.swift
//  Varai
//
//  Animates a saved PKDrawing stroke-by-stroke, point-by-point.
//

import SwiftUI
import PencilKit

// MARK: - Stroke Animator

@MainActor
class StrokeAnimator: ObservableObject {
    @Published var currentDrawing = PKDrawing()
    @Published var isAnimating = false
    @Published var animationComplete = false
    
    private var animationTask: Task<Void, Never>?
    
    func startReplay(drawing: PKDrawing) {
        animationTask?.cancel()
        currentDrawing = PKDrawing()
        isAnimating = true
        animationComplete = false
        
        let strokes = drawing.strokes
        
        animationTask = Task {
            var completedStrokes: [PKStroke] = []
            
            for stroke in strokes {
                let points = Array(stroke.path)
                let totalPoints = points.count
                guard totalPoints > 0 else { continue }
                
                // Cap frames per stroke for smooth but performant animation
                let maxFrames = 60
                let step = max(1, totalPoints / maxFrames)
                
                for pointIndex in stride(from: step, through: totalPoints, by: step) {
                    if Task.isCancelled { return }
                    
                    let partialPoints = Array(points.prefix(pointIndex))
                    let partialPath = PKStrokePath(
                        controlPoints: partialPoints,
                        creationDate: stroke.path.creationDate
                    )
                    let partialStroke = PKStroke(
                        ink: stroke.ink,
                        path: partialPath,
                        transform: stroke.transform,
                        mask: stroke.mask
                    )
                    
                    currentDrawing = PKDrawing(strokes: completedStrokes + [partialStroke])
                    try? await Task.sleep(for: .milliseconds(50))
                }
                
                // Ensure the complete stroke is rendered
                completedStrokes.append(stroke)
                currentDrawing = PKDrawing(strokes: completedStrokes)
                
                // Pause between strokes (skip after last stroke)
                if completedStrokes.count < strokes.count {
                    if Task.isCancelled { return }
                    try? await Task.sleep(for: .milliseconds(600))
                }
            }
            
            isAnimating = false
            animationComplete = true
        }
    }
    
    func stop() {
        animationTask?.cancel()
        isAnimating = false
        animationComplete = false
    }
}

// MARK: - Replay Canvas (Non-Interactive)

struct ReplayCanvasView: UIViewRepresentable {
    let drawing: PKDrawing
    
    func makeUIView(context: Context) -> PKCanvasView {
        let canvas = PKCanvasView()
        canvas.isUserInteractionEnabled = false
        canvas.backgroundColor = .clear
        canvas.drawing = drawing
        return canvas
    }
    
    func updateUIView(_ uiView: PKCanvasView, context: Context) {
        uiView.drawing = drawing
    }
}
