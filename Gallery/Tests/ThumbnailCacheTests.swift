import Gallery
import XCTest

final class ThumbnailCacheTests: XCTestCase {
    func test_thumbnail_isAvailableAfterWarmUp() {
        let cache = ThumbnailCache.shared

        cache.warmUp()

        XCTAssertNotNil(cache.thumbnail(named: "avatar"))
    }

    func test_thumbnail_isNilForUnknownName() {
        XCTAssertNil(ThumbnailCache().thumbnail(named: "missing"))
    }
}
