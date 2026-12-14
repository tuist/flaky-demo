import Gallery
import XCTest

final class ThumbnailCacheTests: XCTestCase {
    func test_badgeThumbnail_isAvailableAfterWarmUp() {
        let cache = ThumbnailCache()

        cache.warmUp()
        cache.waitForWarmUp()

        XCTAssertNotNil(cache.thumbnail(named: "badge"))
    }

    func test_thumbnail_isNilForUnknownName() {
        XCTAssertNil(ThumbnailCache().thumbnail(named: "missing"))
    }
}
