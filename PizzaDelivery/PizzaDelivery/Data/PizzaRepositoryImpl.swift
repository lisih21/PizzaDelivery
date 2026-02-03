
import PizzaDomain

final class PizzaRepositoryImpl: PizzaRepository {
    private let client: APIClient
    
    init(client: APIClient) {
        self.client = client
    }
    
    func getCatalog() async throws -> [Pizza] {
        let dto: PizzaCatalogResponseDTO = try await client.get(path: "/api/pizza/catalog")
        
        return try dto.toDomain()

    }
    
}
    
