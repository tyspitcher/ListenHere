import CoreFoundation
import Testing

@testable import ListenHere

struct RecordingCameraLayoutTests {
    @Test("Landscape side rails leave a full-height camera viewfinder")
    func landscapeViewfinder() {
        let width = RecordingCameraLayout.landscapeViewfinderWidth(
            availableWidth: 844,
            availableHeight: 390
        )

        #expect(width == 520)
        #expect(width > 844 * 0.6)
    }

    @Test("The viewfinder fits beside controls on a landscape iPad")
    func tabletViewfinder() {
        let width = RecordingCameraLayout.landscapeViewfinderWidth(
            availableWidth: 1194,
            availableHeight: 834
        )

        #expect(width == 970)
    }
}
