
import UIKit
import PizzaDomain
import Kingfisher


class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?
    
    private let insecureHandler = InsecureChallengeHandler(
        allowedHosts: ["www.shift-intensive.ru", "shift-intensive.ru"]
    )
    
        
        func scene(_ scene: UIScene,
                   willConnectTo     session: UISceneSession,
                   options connectionOptions: UIScene.ConnectionOptions) {
                
            let downloader = ImageDownloader.default
            downloader.authenticationChallengeResponder = insecureHandler
            KingfisherManager.shared.downloader = downloader

            guard let windowScene = (scene as? UIWindowScene) else { return }
            
            let session = URLSession(
                configuration: .default,
                delegate: InsecureTLSDelegate(allowedHosts: ["www.shift-intensive.ru", "shift-intensive.ru"]),
                delegateQueue: nil
            )
            
            let b = ImageURLBuilder(baseURL: AppConfig.baseimageURL)
            print(AppConfig.baseimageURL)
            print(b.makeURL(from: "/static/images/pizza/7.webp"))
            
      
            let client = APIClient(
                baseURL: AppConfig.baseURL,
                session: session
            )
            
        
            let window = UIWindow(windowScene: windowScene)
            window.rootViewController = TabBarController(client: client)
            window.makeKeyAndVisible()
            self.window = window

    }

}
        
