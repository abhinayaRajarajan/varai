//
//  StrokeDataManager.swift
//  Varai
//
//  Saves and loads PKDrawing data with canvas size for proportional scaling.
//  Checks app bundle first (pre-recorded), falls back to Documents (recording).
//

import Foundation
import PencilKit

struct StrokeRecording: Codable {
    let drawingData: Data
    let canvasWidth: Double
    let canvasHeight: Double
}

enum StrokeDataManager {
    
    // MARK: - File Paths
    
    private static var documentsDirectory: URL {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
    }
    
    private static func safeName(for character: String) -> String {
        character.addingPercentEncoding(withAllowedCharacters: .alphanumerics) ?? character
    }
    
    private static func documentsFileURL(for character: String) -> URL {
        documentsDirectory.appendingPathComponent("\(safeName(for: character)).strokedata")
    }
    
    private static func bundleFileURL(for character: String) -> URL? {
        Bundle.main.url(forResource: safeName(for: character), withExtension: "strokedata")
    }
    
    // MARK: - Save (to Documents — used during recording)
    
    static func save(drawing: PKDrawing, canvasSize: CGSize, for character: String) {
        let recording = StrokeRecording(
            drawingData: drawing.dataRepresentation(),
            canvasWidth: canvasSize.width,
            canvasHeight: canvasSize.height
        )
        do {
            let data = try JSONEncoder().encode(recording)
            try data.write(to: documentsFileURL(for: character))
        } catch {
            print("Failed to save stroke data: \(error)")
        }
    }
    
    // MARK: - Load (bundle first, then Documents)
    
    static func load(for character: String, targetSize: CGSize) -> PKDrawing? {
        // 1. Check app bundle first (pre-recorded, shipped with app)
        // 2. Fall back to Documents directory (recorded at runtime)
        let fileURL: URL
        if let bundleURL = bundleFileURL(for: character) {
            fileURL = bundleURL
        } else {
            fileURL = documentsFileURL(for: character)
        }
        
        guard let data = try? Data(contentsOf: fileURL),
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
    
    // MARK: - Check if recording exists (bundle or Documents)
    
    static func hasRecording(for character: String) -> Bool {
        if bundleFileURL(for: character) != nil {
            return true
        }
        return FileManager.default.fileExists(atPath: documentsFileURL(for: character).path)
    }
    
    // MARK: - Export (list all Documents recordings for transfer to bundle)
    
    static func allDocumentsRecordings() -> [URL] {
        let fm = FileManager.default
        guard let files = try? fm.contentsOfDirectory(at: documentsDirectory, includingPropertiesForKeys: nil) else {
            return []
        }
        return files.filter { $0.pathExtension == "strokedata" }
    }
}
