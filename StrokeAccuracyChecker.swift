//
//  StrokeAccuracyChecker.swift
//  Varai
//
//  Compares user's drawing against saved reference using pixel overlap.
//

import UIKit
import PencilKit

enum StrokeAccuracyChecker {
    
    /// Compare user's drawing against reference. Returns 0.0–1.0 accuracy.
    static func calculateAccuracy(
        userDrawing: PKDrawing,
        referenceDrawing: PKDrawing,
        canvasSize: CGSize
    ) -> Double {
        let scale: CGFloat = 0.25 // quarter-res for performance
        let renderRect = CGRect(origin: .zero, size: canvasSize)
        
        // Create thick tolerance zone from reference
        let thickDrawing = thickenDrawing(referenceDrawing, strokeWidth: 20)
        
        // Render both to images
        let referenceImage = thickDrawing.image(from: renderRect, scale: scale)
        let userImage = userDrawing.image(from: renderRect, scale: scale)
        
        guard referenceImage.size.width > 0, userImage.size.width > 0 else { return 0.0 }
        
        return comparePixels(user: userImage, reference: referenceImage)
    }
    
    /// Capture user's drawing as a UIImage for display
    static func captureDrawingImage(drawing: PKDrawing, canvasSize: CGSize) -> UIImage {
        let rect = CGRect(origin: .zero, size: canvasSize)
        return drawing.image(from: rect, scale: 1.0)
    }
    
    // MARK: - Private
    
    /// Re-create drawing with thicker strokes for tolerance zone
    private static func thickenDrawing(_ drawing: PKDrawing, strokeWidth: CGFloat) -> PKDrawing {
        let thickStrokes = drawing.strokes.map { stroke in
            let points = Array(stroke.path)
            let thickPoints = points.map { point in
                PKStrokePoint(
                    location: point.location,
                    timeOffset: point.timeOffset,
                    size: CGSize(width: strokeWidth, height: strokeWidth),
                    opacity: 1.0,
                    force: point.force,
                    azimuth: point.azimuth,
                    altitude: point.altitude
                )
            }
            let thickPath = PKStrokePath(controlPoints: thickPoints, creationDate: stroke.path.creationDate)
            return PKStroke(ink: PKInk(.pen, color: .black), path: thickPath, transform: stroke.transform, mask: stroke.mask)
        }
        return PKDrawing(strokes: thickStrokes)
    }
    
    /// Compare pixel overlap between user drawing and reference tolerance zone
    private static func comparePixels(user: UIImage, reference: UIImage) -> Double {
        guard let userCG = user.cgImage, let refCG = reference.cgImage else { return 0.0 }
        
        let width = min(userCG.width, refCG.width)
        let height = min(userCG.height, refCG.height)
        guard width > 0, height > 0 else { return 0.0 }
        
        let bytesPerPixel = 4
        let bytesPerRow = width * bytesPerPixel
        let totalBytes = bytesPerRow * height
        
        var userData = [UInt8](repeating: 0, count: totalBytes)
        var refData = [UInt8](repeating: 0, count: totalBytes)
        
        let colorSpace = CGColorSpaceCreateDeviceRGB()
        let bitmapInfo = CGImageAlphaInfo.premultipliedLast.rawValue
        
        guard let userCtx = CGContext(data: &userData, width: width, height: height,
                                       bitsPerComponent: 8, bytesPerRow: bytesPerRow,
                                       space: colorSpace, bitmapInfo: bitmapInfo),
              let refCtx = CGContext(data: &refData, width: width, height: height,
                                     bitsPerComponent: 8, bytesPerRow: bytesPerRow,
                                     space: colorSpace, bitmapInfo: bitmapInfo) else {
            return 0.0
        }
        
        let drawRect = CGRect(x: 0, y: 0, width: width, height: height)
        userCtx.draw(userCG, in: drawRect)
        refCtx.draw(refCG, in: drawRect)
        
        var userInZone = 0
        var totalUserPixels = 0
        let alphaThreshold: UInt8 = 30
        
        // Check alpha channel (every 4th byte)
        for i in stride(from: 3, to: totalBytes, by: bytesPerPixel) {
            if userData[i] > alphaThreshold {
                totalUserPixels += 1
                if refData[i] > alphaThreshold {
                    userInZone += 1
                }
            }
        }
        
        guard totalUserPixels > 0 else { return 0.0 }
        return Double(userInZone) / Double(totalUserPixels)
    }
}
