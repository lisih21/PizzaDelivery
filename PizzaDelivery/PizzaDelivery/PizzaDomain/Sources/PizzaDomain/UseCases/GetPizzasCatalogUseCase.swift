



public protocol PizzaRepository: Sendable {
    func getCatalog() async throws -> [Pizza]
}

public protocol GetPizzasCatalogUseCase: Sendable {
    func execute() async throws -> [Pizza]
}



public final class GetPizzasCatalogUseCaseImpl: GetPizzasCatalogUseCase {
    private let repository: PizzaRepository

    public init(repository: PizzaRepository) {
            self.repository = repository
    }

    public func execute() async throws -> [Pizza] {
        try await repository.getCatalog()
    }
}
