import Foundation


public typealias Money = Decimal

// MARK: - Ingredient / Topping

public enum PizzaIngredientType: String, CaseIterable, Sendable {
    // RawValue по умолчанию = имени кейса (мы используем UPPERCASE, как в API).
    case PINEAPPLE
    case MOZZARELLA
    case PEPERONI
    case GREEN_PEPPER
    case MUSHROOMS
    case BASIL
    case CHEDDAR
    case PARMESAN
    case FETA
    case HAM
    case PICKLE
    case TOMATO
    case BACON
    case ONION
    case CHILE
    case SHRIMPS
    case CHICKEN_FILLET
    case MEATBALLS
}

// MARK: - Pizza Size Type
public enum PizzaSizeType: String, CaseIterable, Sendable {
    case SMALL
    case MEDIUM
    case LARGE
}

// MARK: - Pizza Dough Type
public enum PizzaDoughType: String, CaseIterable, Sendable {
    case THIN
    case THICK
}


// MARK: - Ingredient (и для ingredients, и для toppings)
public struct PizzaIngredient: Equatable, Sendable {
    public let img: String
    public let price: Money
    public let type: PizzaIngredientType

    public init(img: String, price: Money, type: PizzaIngredientType) {
        self.img = img
        self.price = price
        self.type = type
    }
}

// MARK: - Size
public struct PizzaSize: Equatable, Sendable {
    public let price: Money
    public let type: PizzaSizeType

    public init(price: Money, type: PizzaSizeType) {
        self.price = price
        self.type = type
    }
}

// MARK: - Dough
public struct PizzaDough: Equatable, Sendable {
    public let price: Money
    public let type: PizzaDoughType

    public init(price: Money, type: PizzaDoughType) {
        self.price = price
        self.type = type
    }
}


// MARK: - Pizza
public struct Pizza: Equatable, Sendable {
    public let id: String
    public let name: String
    public let description: String
    public let img: String

    public let ingredients: [PizzaIngredient]
    public let toppings: [PizzaIngredient]

    public let sizes: [PizzaSize]
    public let doughs: [PizzaDough]

    public let calories: Double
    public let protein: String
    public let totalFat: String
    public let carbohydrates: String
    public let sodium: String

    public let allergens: [String]

    public let isVegetarian: Bool
    public let isGlutenFree: Bool
    public let isNew: Bool
    public let isHit: Bool
    
   
    public init(
        id: String,
        name: String,
        description: String,
        img: String,
        ingredients: [PizzaIngredient],
        toppings: [PizzaIngredient],
        sizes: [PizzaSize],
        doughs: [PizzaDough],
        calories: Double,
        protein: String,
        totalFat: String,
        carbohydrates: String,
        sodium: String,
        allergens: [String],
        isVegetarian: Bool,
        isGlutenFree: Bool,
        isNew: Bool,
        isHit: Bool
    ) {
        self.id = id
        self.name = name
        self.description = description
        self.img = img
        self.ingredients = ingredients
        self.toppings = toppings
        self.sizes = sizes
        self.doughs = doughs
        self.calories = calories
        self.protein = protein
        self.totalFat = totalFat
        self.carbohydrates = carbohydrates
        self.sodium = sodium
        self.allergens = allergens
        self.isVegetarian = isVegetarian
        self.isGlutenFree = isGlutenFree
        self.isNew = isNew
        self.isHit = isHit
    }
    
    
}
