////
////  APIClient.swift
////  PizzaDelivery
////
////  Created by Olesya Sinitsyna on 27.01.2026.
////
//
//import Foundation
//
//final class APIClient {
//    private let session: URLSession
//    private let baseURL: URL
//    private let delegate = InsecureSessionDelegate()
//
//    private let decoder: JSONDecoder
//    
//    init( baseURL: URL, session: URLSession =  .shared) {
//        self.baseURL = baseURL
//        self.session = session
//        self.decoder = JSONDecoder()
//    }
//    
//    
//    func get<T: Decodable>(path: String) async throws -> T {
//        
//        let url = baseURL.appendingPathComponent(path)
//            
//        
//        var request = URLRequest(url: url)
//        request.httpMethod = "GET"
//        request.setValue("application/json", forHTTPHeaderField: "Accept")
//        
//        do {
//            let (data, response) = try await session.data(for: request)
//            
//            guard let http = response as? HTTPURLResponse else { throw NetworkError.invalidResponse }
//            guard (200...299).contains(http.statusCode) else { throw NetworkError.httpStatus(http.statusCode, data) }
//            
//            do {
//                return try decoder.decode(T.self, from: data)
//            } catch {
//                throw NetworkError.decoding(error)
//            }
//        } catch let error as NetworkError {
//            throw error
//        } catch {
//            throw NetworkError.transport(error)
//        }
//    }
//}
//




import Foundation




final class APIClient {
    private let session: URLSession
    private let baseURL: URL
    private let decoder: JSONDecoder

    init(baseURL: URL, session: URLSession = .shared, decoder: JSONDecoder = JSONDecoder()) {
        self.baseURL = baseURL
        self.session = session
        self.decoder = decoder
    }


    func get<T: Decodable>(path: String) async throws -> T {

        let url = baseURL.appendingPathComponent(path)


        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("application/json", forHTTPHeaderField: "Accept")

        do {
            let (data, response) = try await session.data(for: request)

            guard let http = response as? HTTPURLResponse else { throw NetworkError.invalidResponse }
            guard (200...299).contains(http.statusCode) else { throw NetworkError.httpStatus(http.statusCode, data) }

            do {
                return try decoder.decode(T.self, from: data)
            } catch {
                throw NetworkError.decoding(error)
            }
        } catch let error as NetworkError {
            throw error
        } catch {
            throw NetworkError.transport(error)
        }
    }
}



