//
//  SceneDelegate.swift
//  PizzaDelivery
//
//  Created by Olesya Sinitsyna on 26.01.2026.
//

import UIKit
import PizzaDomain

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?
    
        
        func scene(_ scene: UIScene,
                   willConnectTo     session: UISceneSession,
                   options connectionOptions: UIScene.ConnectionOptions) {

            guard let windowScene = (scene as? UIWindowScene) else { return }
            
            let session = URLSession(
                configuration: .default,
                delegate: InsecureTLSDelegate(allowedHosts: ["www.shift-intensive.ru", "shift-intensive.ru"]),
                delegateQueue: nil
            )

            
            let client = APIClient(
                baseURL: URL(string: "https://www.shift-intensive.ru")!,
                session: session
            )
            
            
            guard let windowScene = (scene as? UIWindowScene) else { return }
            let window = UIWindow(windowScene: windowScene)

            window.rootViewController = TabBarController(client: client)
            window.makeKeyAndVisible()
            self.window = window

    }

}
        
