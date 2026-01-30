//
//  ViewController.swift
//  PizzaDelivery
//
//  Created by Olesya Sinitsyna on 26.01.2026.
//

import UIKit
 import Foundation

class ViewController: UIViewController {
    private let client: APIClient
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    init(client: APIClient) {
        self.client = client
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    

}

