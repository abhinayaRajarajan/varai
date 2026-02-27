//
//  StrokeDataManager.swift
//  Varai
//
//  Saves and loads PKDrawing data with canvas size for proportional scaling.
//

import Foundation
import PencilKit

struct StrokeRecording: Codable {
    let drawingData: Data
    let canvasWidth: Double
    let canvasHeight: Double
}

enum StrokeDataManager {
    
    private static var documentsDirectory: URL {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
    }
    
    private static func fileURL(for character: String) -> URL {
        let safeName = character.addingPercentEncoding(withAllowedCharacters: .alphanumerics) ?? character
        return documentsDirectory.appendingPathComponent("\(safeName).strokedata")
    }
    
    static func save(drawing: PKDrawing, canvasSize: CGSize, for character: String) {
        let recording = StrokeRecording(
            drawingData: drawing.dataRepresentation(),
            canvasWidth: canvasSize.width,
            canvasHeight: canvasSize.height
        )
        do {
            let data = try JSONEncoder().encode(recording)
            try data.write(to: fileURL(for: character))
        } catch {
            print("Failed to save stroke data: \(error)")
        }
    }
    
    static func load(for character: String, targetSize: CGSize) -> PKDrawing? {
        guard let data = try? Data(contentsOf: fileURL(for: character)),
              let recording = try? JSONDecoder().decode(StrokeRecording.self, from: data),
              let drawing = try? PKDrawing(data: recording.drawingData) else {
            return nil
        }
        
        let scaleX = targetSize.width / recording.canvasWidth
        let scaleY = targetSize.height / recording.canvasHeight
        
        // Skip transform if canvas size hasn't changed
        if abs(scaleX - 1.0) < 0.01 && abs(scaleY - 1.0) < 0.01 {
            return drawing
        }
        
        return drawing.transformed(using: CGAffineTransform(scaleX: scaleX, y: scaleY))
    }
    
    static func hasRecording(for character: String) -> Bool {
        FileManager.default.fileExists(atPath: fileURL(for: character).path)
    }
}
