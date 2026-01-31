

public protocol PizzaRepository {
    func getCatalog() async throws -> [Pizza]
}

public protocol GetPizzasCatalogUseCase {
    func execute() async throws -> [Pizza]
}


public struct GetPizzasCatalogUseCaseImpl: GetPizzasCatalogUseCase {
    private let repository: PizzaRepository

    public init(repository: PizzaRepository) {
        self.repository = repository
    }

    public func execute() async throws -> [Pizza] {
        try await repository.getCatalog()
    }
}
