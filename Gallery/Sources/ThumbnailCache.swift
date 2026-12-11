import Foundation

/// Keeps decoded thumbnails in memory so the gallery can show them without decoding again.
public final class ThumbnailCache: @unchecked Sendable {
    public static let shared = ThumbnailCache()

    private let lock = NSLock()
    private var thumbnails: [String: Data] = [:]
    private var didStartWarmUp = false

    public init() {}

    /// Decodes the bundled thumbnails.
    public func warmUp() {
        lock.lock()
        defer { lock.unlock() }
        guard !didStartWarmUp else { return }
        didStartWarmUp = true

        thumbnails.merge(Self.decodeBundledThumbnails()) { current, _ in current }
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
            "badge": Data([0x89, 0x50, 0x4E, 0x47]),
        ]
    }
}
