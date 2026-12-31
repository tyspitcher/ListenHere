import CoreFoundation
import Testing

@testable import ListenHere

struct ManagedPhotoAspectRatioTests {
    @Test("EXIF rotation determines the visible photo aspect")
    func rotatedPhotoAspect() {
        #expect(ManagedPhotoAspectRatio.isLandscape(
            pixelWidth: 4032, pixelHeight: 3024, exifOrientation: 6
        ) == false)
        #expect(ManagedPhotoAspectRatio.isLandscape(
            pixelWidth: 4032, pixelHeight: 3024, exifOrientation: 1
        ))
        #expect(ManagedPhotoAspectRatio.isLandscape(
            pixelWidth: 3024, pixelHeight: 4032, exifOrientation: 8
        ))
    }
}
