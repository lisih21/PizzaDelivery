

import Foundation
public protocol CalculatePizzaTotalPriceUseCase {
    func execute(size: PizzaSize,
                 dough: PizzaDough,
                 toppings: [PizzaIngredient]) -> Int
}



public struct CalculatePizzaTotalPriceUseCaseImpl: CalculatePizzaTotalPriceUseCase {

    public init() {}

    public func execute(
            size: PizzaSize,
            dough: PizzaDough,
            toppings: [PizzaIngredient]
    ) -> Int {
        let sizePrice = size.price
        let doughPrice = dough.price
        let toppingsPrice = toppings .map(\.price).reduce(0, +)
        let total = sizePrice + doughPrice + toppingsPrice
        
        return NSDecimalNumber(decimal: total).intValue
        
            
    }
    
}

