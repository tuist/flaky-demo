import Foundation

/// Keeps decoded thumbnails in memory so the gallery can show them without decoding again.
public final class ThumbnailCache: @unchecked Sendable {
    public static let shared = ThumbnailCache()

    private let lock = NSLock()
    private var thumbnails: [String: Data] = [:]
    private var didStartWarmUp = false
    private let warmUpGroup = DispatchGroup()

    public init() {}

    /// Starts decoding the bundled thumbnails in the background, so warming
    /// up the cache no longer blocks the caller. Call `waitForWarmUp()` when
    /// the thumbnails must be available.
    public func warmUp() {
        lock.lock()
        defer { lock.unlock() }
        guard !didStartWarmUp else { return }
        didStartWarmUp = true

        warmUpGroup.enter()
        DispatchQueue.global(qos: .userInitiated).async {
            let decoded = Self.decodeBundledThumbnails()
            self.lock.lock()
            self.thumbnails.merge(decoded) { current, _ in current }
            self.lock.unlock()
            self.warmUpGroup.leave()
        }
    }

    /// Blocks until a started warm-up has finished decoding. Returns
    /// immediately when no warm-up is running.
    public func waitForWarmUp() {
        warmUpGroup.wait()
    }

    public func thumbnail(named name: String) -> Data? {
        lock.lock()
        defer { lock.unlock() }
        return thumbnails[name]
    }

    static func decodeBundledThumbnails() -> [String: Data] {
        // Stands in for decoding image files from the bundle.
        Thread.sleep(forTimeInterval: 0.05)
        return [
            "avatar": Data([0x89, 0x50, 0x4E, 0x47]),
            "banner": Data([0x89, 0x50, 0x4E, 0x47]),
            "cover": Data([0x89, 0x50, 0x4E, 0x47]),
        ]
    }
}
