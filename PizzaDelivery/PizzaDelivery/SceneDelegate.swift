//
//  SceneDelegate.swift
//  PizzaDelivery
//
//  Created by Olesya Sinitsyna on 26.01.2026.
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?
    
    


    func scene(_ scene: UIScene,
               willConnectTo     session: UISceneSession,
               options connectionOptions: UIScene.ConnectionOptions) {

        guard let windowScene = (scene as? UIWindowScene) else { return }
        
        let session = makeSession()

        
        let client = APIClient(
            baseURL: URL(string: "https://shift-intensive.ru")!,
            session: session
        )
        

        let window = UIWindow(windowScene: windowScene)
//        window.rootViewController = ViewController(client: client)
        window.rootViewController = ViewController(catalogProvider: MockPizzaCatalogProvider())

        window.makeKeyAndVisible()
        self.window = window
    }

    func makeSession() -> URLSession {
    #if DEBUG
        let config = URLSessionConfiguration.default
        return URLSession(configuration: config,
                          delegate: InsecureSessionDelegate(),
                          delegateQueue: nil)
    #else
        return .shared
    #endif
    }


}

