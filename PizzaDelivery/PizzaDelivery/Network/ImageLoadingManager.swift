
import UIKit

final class ImageLoadingManager {
    static let shared = ImageLoadingManager()

    private let cache = NSCache<NSURL, UIImage>()
    private let session: URLSession

    private init() {
        self.session = URLSession(
            configuration: .default,
            delegate: InsecureTLSDelegate(allowedHosts: ["www.shift-intensive.ru", "shift-intensive.ru"]),
            delegateQueue: nil
        )
    }

    func load(from url: URL) async throws -> UIImage {
        if let cached = cache.object(forKey: url as NSURL) {
            return cached
        }

        let (data, response) = try await session.data(from: url)

        guard let http = response as? HTTPURLResponse, (200...299).contains(http.statusCode) else {
            throw URLError(.badServerResponse)
        }

        guard let image = UIImage(data: data) else {
            throw URLError(.cannotDecodeContentData)
        }

        cache.setObject(image, forKey: url as NSURL)
        return image
    }
}

