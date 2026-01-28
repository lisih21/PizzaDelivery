//
//  ViewController.swift
//  PizzaDelivery
//
//  Created by Olesya Sinitsyna on 26.01.2026.
//

import UIKit
 import Foundation

//class ViewController: UIViewController {
//    private let client: APIClient
//    
//    
//    override func viewDidLoad() {
//        super.viewDidLoad()
//        testNetwork()
//    }
//    
//    init(client: APIClient) {
//        self.client = client
//        super.init(nibName: nil, bundle: nil)
//    }
//    
//    required init?(coder: NSCoder) {
//        fatalError("init(coder:) has not been implemented")
//    }
//    
//    private func testNetwork() {
//        Task {
//            do {
//                let response: PizzaCatalogResponseDTO =
//                try await client.get(path: "/api/pizza/catalog")
//                
//                print("Catalog count:", response.catalog.count)
//            } catch {
//                print("Network error:", error)
//            }
//        }
//    }
//}

final class ViewController: UIViewController {
    private let catalogProvider: PizzaCatalogProviding

    init(catalogProvider: PizzaCatalogProviding) {
        self.catalogProvider = catalogProvider
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) { fatalError() }

    override func viewDidLoad() {
        super.viewDidLoad()

        Task {
            do {
                let response = try await catalogProvider.fetchCatalog()
                print("Catalog count:", response.catalog.count)
            } catch {
                print("Error:", error)
            }
        }
    }
}



import Foundation

protocol PizzaCatalogProviding {
    func fetchCatalog() async throws -> PizzaCatalogResponseDTO
}

final class MockPizzaCatalogProvider: PizzaCatalogProviding {

    func fetchCatalog() async throws -> PizzaCatalogResponseDTO {
        PizzaCatalogResponseDTO(
            success: true,
            reason: nil,
            catalog: [
                pepperoni(),
                cheese(),
                doubleChicken(),
                hamAndCheese()
            ]
        )
    }

    // MARK: - Pizzas

    private func pepperoni() -> PizzaDTO {
        PizzaDTO(
            id: "1",
            name: "Пепперони",
            ingredients: [
                .init(img: img("mozzarella"), price: 0, type: .mozzarella),
                .init(img: img("peperoni"),  price: 0, type: .peperoni),
                .init(img: img("tomato"),    price: 0, type: .tomato)
            ],
            toppings: [
                .init(img: img("bacon"),      price: 79, type: .bacon),
                .init(img: img("onion"),      price: 39, type: .onion),
                .init(img: img("chile"),      price: 59, type: .chile),
                .init(img: img("mushrooms"),  price: 59, type: .mushrooms)
            ],
            description: "Пикантная пепперони, моцарелла, фирменный томатный соус",
            sizes: sizes(baseSmall: 299, baseMedium: 389, baseLarge: 469),
            doughs: doughs(),
            calories: 980,
            protein: "42 г",
            totalFat: "38 г",
            carbohydrates: "110 г",
            sodium: "2.1 г",
            allergens: ["молоко", "глютен"],
            isVegetarian: false,
            isGlutenFree: false,
            isNew: true,
            isHit: true,
            img: img("pizza_pepperoni")
        )
    }

    private func cheese() -> PizzaDTO {
        PizzaDTO(
            id: "2",
            name: "Сырная",
            ingredients: [
                .init(img: img("mozzarella"), price: 0, type: .mozzarella),
                .init(img: img("cheddar"),    price: 0, type: .cheddar),
                .init(img: img("parmesan"),   price: 0, type: .parmesan),
                .init(img: img("basil"),      price: 0, type: .basil)
            ],
            toppings: [
                .init(img: img("feta"),       price: 79, type: .feta),
                .init(img: img("pickle"),     price: 39, type: .pickle),
                .init(img: img("tomato"),     price: 39, type: .tomato)
            ],
            description: "Моцарелла, чеддер, пармезан, соус альфредо",
            sizes: sizes(baseSmall: 289, baseMedium: 369, baseLarge: 449),
            doughs: doughs(),
            calories: 910,
            protein: "36 г",
            totalFat: "41 г",
            carbohydrates: "98 г",
            sodium: "1.8 г",
            allergens: ["молоко", "глютен"],
            isVegetarian: true,
            isGlutenFree: false,
            isNew: false,
            isHit: true,
            img: img("pizza_cheese")
        )
    }

    private func doubleChicken() -> PizzaDTO {
        PizzaDTO(
            id: "3",
            name: "Двойной цыплёнок",
            ingredients: [
                .init(img: img("chicken"),    price: 0, type: .chickenFillet),
                .init(img: img("mozzarella"), price: 0, type: .mozzarella),
                .init(img: img("tomato"),     price: 0, type: .tomato)
            ],
            toppings: [
                .init(img: img("chicken"),     price: 79, type: .chickenFillet),
                .init(img: img("bacon"),       price: 79, type: .bacon),
                .init(img: img("greenPepper"), price: 49, type: .greenPepper),
                .init(img: img("onion"),       price: 39, type: .onion)
            ],
            description: "Цыплёнок, моцарелла, фирменный соус альфредо",
            sizes: sizes(baseSmall: 389, baseMedium: 469, baseLarge: 549),
            doughs: doughs(),
            calories: 1040,
            protein: "48 г",
            totalFat: "44 г",
            carbohydrates: "102 г",
            sodium: "2.3 г",
            allergens: ["молоко", "глютен"],
            isVegetarian: false,
            isGlutenFree: false,
            isNew: false,
            isHit: true,
            img: img("pizza_double_chicken")
        )
    }

    private func hamAndCheese() -> PizzaDTO {
        PizzaDTO(
            id: "4",
            name: "Ветчина и сыр",
            ingredients: [
                .init(img: img("ham"),        price: 0, type: .ham),
                .init(img: img("mozzarella"), price: 0, type: .mozzarella),
                .init(img: img("tomato"),     price: 0, type: .tomato)
            ],
            toppings: [
                .init(img: img("basil"),      price: 19, type: .basil),
                .init(img: img("mushrooms"),  price: 59, type: .mushrooms),
                .init(img: img("onion"),      price: 39, type: .onion)
            ],
            description: "Ветчина, моцарелла, томатный соус",
            sizes: sizes(baseSmall: 389, baseMedium: 469, baseLarge: 549),
            doughs: doughs(),
            calories: 990,
            protein: "40 г",
            totalFat: "39 г",
            carbohydrates: "108 г",
            sodium: "2.0 г",
            allergens: ["молоко", "глютен"],
            isVegetarian: false,
            isGlutenFree: false,
            isNew: false,
            isHit: false,
            img: img("pizza_ham_cheese")
        )
    }

    // MARK: - Builders

    private func sizes(baseSmall: Double, baseMedium: Double, baseLarge: Double) -> [PizzaSizeDTO] {
        [
            .init(price: baseSmall,  type: .small),
            .init(price: baseMedium, type: .medium),
            .init(price: baseLarge,  type: .large)
        ]
    }

    private func doughs() -> [PizzaDoughDTO] {
        [
            .init(price: 0, type: .thin),
            .init(price: 0, type: .thick)
        ]
    }

    private func img(_ key: String) -> String {
        // Можно заменить на реальные ссылки из фигмы/ассетов.
        // Сейчас это стабильно валидные URL-строки.
        "https://example.com/\(key).png"
    }
}
