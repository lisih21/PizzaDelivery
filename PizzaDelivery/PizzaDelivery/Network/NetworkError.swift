//
//  NetworkError.swift
//  PizzaDelivery
//
//  Created by Olesya Sinitsyna on 27.01.2026.
//

import Foundation


 enum NetworkError: Error {
     case invalidResponse
     case httpStatus(Int, Data?)
     case decoding(Error)
     case transport(Error) // problem with internet connection
     case unowned
}
