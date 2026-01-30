//
//  CalculatePizzaMinPriceUseCase.swift
//  PizzaDomain
//
//  Created by Olesya Sinitsyna on 29.01.2026.
//


import Foundation

public protocol CalculatePizzaMinPriceUseCase {
    func execute(sizes: [PizzaSize]) -> Int
}

public struct CalculatePizzaMinPriceUseCaseImpl: CalculatePizzaMinPriceUseCase {

    public init() {}

    public func execute(sizes: [PizzaSize]) -> Int {
        let minDecimal = sizes.map(\.price).min() ?? 0
        return NSDecimalNumber(decimal: minDecimal).intValue
    }
}
