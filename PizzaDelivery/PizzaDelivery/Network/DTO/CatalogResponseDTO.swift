//
//  CatalogResponseDTO.swift
//  PizzaDelivery
//
//  Created by Olesya Sinitsyna on 26.01.2026.
//


// MARK: - Response

struct PizzaCatalogResponseDTO: Decodable {
    let success: Bool
    let reason: String?
    let catalog: [PizzaDTO]
}

// MARK: - Pizza

struct PizzaDTO: Decodable {
    let id: String
    let name: String
    let ingredients: [PizzaIngredientDTO]
    let toppings: [PizzaIngredientDTO]
    let description: String
    let sizes: [PizzaSizeDTO]
    let doughs: [PizzaDoughDTO]
    let calories: Double
    let protein: String
    let totalFat: String
    let carbohydrates: String
    let sodium: String
    let allergens: [String]
    let isVegetarian: Bool
    let isGlutenFree: Bool
    let isNew: Bool
    let isHit: Bool
    let img: String
}

// MARK: - Ingredient / Topping

struct PizzaIngredientDTO: Decodable {
    let img: String
    let price: Double
    let type: PizzaIngredientTypeDTO
}

enum PizzaIngredientTypeDTO: String, Decodable {
    case pineapple = "PINEAPPLE"
    case mozzarella = "MOZZARELLA"
    case peperoni = "PEPERONI"
    case greenPepper = "GREEN_PEPPER"
    case mushrooms = "MUSHROOMS"
    case basil = "BASIL"
    case cheddar = "CHEDDAR"
    case parmesan = "PARMESAN"
    case feta = "FETA"
    case ham = "HAM"
    case pickle = "PICKLE"
    case tomato = "TOMATO"
    case bacon = "BACON"
    case onion = "ONION"
    case chile = "CHILE"
    case shrimps = "SHRIMPS"
    case chickenFillet = "CHICKEN_FILLET"
    case meatballs = "MEATBALLS"
}

// MARK: - Size

struct PizzaSizeDTO: Decodable {
    let price: Double
    let type: PizzaSizeTypeDTO
}

enum PizzaSizeTypeDTO: String, Decodable {
    case small = "SMALL"
    case medium = "MEDIUM"
    case large = "LARGE"
}

// MARK: - Dough

struct PizzaDoughDTO: Decodable {
    let price: Double
    let type: PizzaDoughTypeDTO
}

enum PizzaDoughTypeDTO: String, Decodable {
    case thin = "THIN"
    case thick = "THICK"
}
