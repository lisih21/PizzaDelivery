


import UIKit

func makeImageURL(baseURL: URL, path: String) -> URL? {
    if path.hasPrefix("http") { return URL(string: path) }
    return baseURL.appendingPathComponent(path)
}

final class ImageLoader {
    
}

