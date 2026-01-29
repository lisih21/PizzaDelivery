//
//  PizzaDataError.swift
//  PizzaDelivery
//
//  Created by Olesya Sinitsyna on 29.01.2026.
//


enum PizzaDataError: Error {
    case apiFailure(reason: String?)
    case unknownIngredientType(String)
    case unknownSizeType(String)
    case unknownDoughType(String)
}
