import Gallery
import XCTest

final class ThumbnailCacheTests: XCTestCase {
    func test_thumbnail_isNilForUnknownName() {
        XCTAssertNil(ThumbnailCache().thumbnail(named: "missing"))
    }
}
