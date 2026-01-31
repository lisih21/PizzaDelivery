
import UIKit

enum AppConfig {
    static let baseURL: URL = {
        guard let url = URL(string: "https://www.shift-intensive.ru") else {
            fatalError("Invalid base URL")
        }
        return url
    }()
    
    static let  baseimageURL: URL = {
        guard let urlImage = URL(string: "https://www.shift-intensive.ru/api/")

        else {
            fatalError("Invalid imageBase URL")
        }
        return urlImage
    }()
}
