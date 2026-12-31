// Reads photo dimensions without decoding the image on the main actor.

import Foundation
import ImageIO

enum ManagedPhotoAspectRatio {
    static func isLandscape(_ photoURL: URL?) async -> Bool {
        guard let photoURL else { return false }

        return await Task.detached(priority: .userInitiated) {
            guard let source = CGImageSourceCreateWithURL(photoURL as CFURL, nil),
                  let properties = CGImageSourceCopyPropertiesAtIndex(source, 0, nil) as? [CFString: Any],
                  let width = properties[kCGImagePropertyPixelWidth] as? CGFloat,
                  let height = properties[kCGImagePropertyPixelHeight] as? CGFloat else {
                return false
            }
            let orientation = (properties[kCGImagePropertyOrientation] as? NSNumber)?.uint32Value ?? 1
            return isLandscape(pixelWidth: width, pixelHeight: height, exifOrientation: orientation)
        }.value
    }

    static func isLandscape(pixelWidth: CGFloat, pixelHeight: CGFloat, exifOrientation: UInt32) -> Bool {
        // A portrait JPEG can retain landscape sensor dimensions and use EXIF to rotate it.
        // Match ImageIO's transformed thumbnail so the composer uses the displayed aspect.
        let swapsAxes = (5...8).contains(exifOrientation)
        return swapsAxes ? pixelHeight > pixelWidth : pixelWidth > pixelHeight
    }
}
