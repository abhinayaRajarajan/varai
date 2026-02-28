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
    
    // Map Tamil characters to safe ASCII filenames
    private static let fileNameMap: [String: String] = [
        "அ": "stroke_a", "ஆ": "stroke_aa", "இ": "stroke_e", "ஈ": "stroke_ee",
        "உ": "stroke_u", "ஊ": "stroke_uu", "எ": "stroke_ye", "ஏ": "stroke_yae",
        "ஐ": "stroke_i", "ஒ": "stroke_o", "ஓ": "stroke_oa", "ஔ": "stroke_ow",
        "க்": "stroke_ak", "ங்": "stroke_ing", "ச்": "stroke_ich", "ஞ்": "stroke_inj",
        "ட்": "stroke_it", "ண்": "stroke_inn", "த்": "stroke_ith", "ந்": "stroke_indh",
        "ப்": "stroke_ip", "ம்": "stroke_im", "ய்": "stroke_yi", "ர்": "stroke_ir",
        "ல்": "stroke_il", "வ்": "stroke_iv", "ழ்": "stroke_izh", "ள்": "stroke_ill",
        "ற்": "stroke_irr", "ன்": "stroke_in", "ஃ": "stroke_aak"
    ]
    
    private static func safeName(for character: String) -> String {
        fileNameMap[character] ?? character.addingPercentEncoding(withAllowedCharacters: .alphanumerics) ?? character
    }
    
    private static func documentsFileURL(for character: String) -> URL {
        documentsDirectory.appendingPathComponent("\(safeName(for: character)).strokedata")
    }
    
    // MARK: - Load from embedded Base64 data (pre-recorded, shipped with app)
    
    private static func loadFromEmbedded(for character: String) -> Data? {
        guard let base64String = embeddedStrokeData[character],
              let data = Data(base64Encoded: base64String) else {
            return nil
        }
        return data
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
    
    // MARK: - Load (embedded first, then Documents)
    
    static func load(for character: String, targetSize: CGSize) -> PKDrawing? {
        // 1. Check embedded data first (pre-recorded, shipped with app)
        // 2. Fall back to Documents directory (recorded at runtime)
        let data: Data
        if let embeddedData = loadFromEmbedded(for: character) {
            data = embeddedData
        } else if let fileData = try? Data(contentsOf: documentsFileURL(for: character)) {
            data = fileData
        } else {
            return nil
        }
        
        guard let recording = try? JSONDecoder().decode(StrokeRecording.self, from: data),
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
    
    // MARK: - Check if recording exists (embedded or Documents)
    
    static func hasRecording(for character: String) -> Bool {
        if embeddedStrokeData[character] != nil {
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
