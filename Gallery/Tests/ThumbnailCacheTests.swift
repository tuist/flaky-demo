import Gallery
import XCTest

final class ThumbnailCacheTests: XCTestCase {
    func test_iconThumbnail_isAvailableAfterWarmUp() {
        let cache = ThumbnailCache()

        cache.warmUp()
        cache.waitForWarmUp()

        XCTAssertNotNil(cache.thumbnail(named: "icon"))
    }

    func test_thumbnail_isNilForUnknownName() {
        XCTAssertNil(ThumbnailCache().thumbnail(named: "missing"))
    }
}
