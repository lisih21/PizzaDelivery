//
//  Mapping.swift
//  PizzaDelivery
//
//  Created by Olesya Sinitsyna on 29.01.2026.
//


import Foundation

import PizzaDomain



// MARK: -to[Pizza]

extension PizzaCatalogResponseDTO {
    func toDomain() throws -> [Pizza] {
        guard success else {
            throw PizzaDataError.apiFailure(reason: reason)
            
        }
        return try catalog.map{ try $0.toDomain() }
    }
    
}


// MARK: -toPizza

extension PizzaDTO {
    func toDomain() throws -> Pizza {
        Pizza(
            id: id,
            name: name,
            description: description,
            img: img,
            ingredients: try ingredients.map { try $0.toDomain() },
            toppings: try toppings.map { try $0.toDomain() },
            sizes: try sizes.map { try $0.toDomain() },
            doughs: try doughs.map { try $0.toDomain() },
            calories: Double(calories),
            protein: protein,
            totalFat: totalFat,
            carbohydrates: carbohydrates,
            sodium: sodium,
            allergens: allergens,
            isVegetarian: isVegetarian,
            isGlutenFree: isGlutenFree,
            isNew: isNew,
            isHit: isHit
        )
    }
}

// MARK: -toPizzaIngredient

extension PizzaIngredientDTO {
    func toDomain() throws -> PizzaIngredient {
        guard let type = PizzaIngredientType(rawValue: type.rawValue) else {
            throw PizzaDataError.unknownIngredientType(type.rawValue)
        }
        
        return PizzaIngredient(
        img: img,
        price: Decimal(price),
        type:type
        )
    }
}

// MARK: -toPizzaSize

extension PizzaSizeDTO {
    func toDomain() throws -> PizzaSize {
        guard let type = PizzaSizeType(rawValue: type.rawValue) else {
            throw PizzaDataError.unknownSizeType(type.rawValue)
        }
        
        return PizzaSize(
        price: Decimal(price),
        type:type
        )
    }
}

// MARK: -toPizzaDough

extension PizzaDoughDTO {
    func toDomain() throws -> PizzaDough {
        guard let type = PizzaDoughType(rawValue: type.rawValue) else {
            throw PizzaDataError.unknownSizeType(type.rawValue)
        }
        
        return PizzaDough(
        price: Decimal(price),
        type:type
        )
    }
}



