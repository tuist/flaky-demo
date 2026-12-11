import Gallery
import XCTest

final class ThumbnailCacheTests: XCTestCase {
    func test_bannerThumbnail_isAvailableAfterWarmUp() {
        let cache = ThumbnailCache.shared

        cache.warmUp()

        XCTAssertNotNil(cache.thumbnail(named: "banner"))
    }

    func test_thumbnail_isNilForUnknownName() {
        XCTAssertNil(ThumbnailCache().thumbnail(named: "missing"))
    }
}
