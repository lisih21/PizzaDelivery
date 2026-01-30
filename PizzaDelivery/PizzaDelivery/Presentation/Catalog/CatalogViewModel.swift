
import PizzaDomain
import Foundation

final class CatalogViewModel {
    
    private let getCatalogUseCase: GetPizzasCatalogUseCase
    private let calculateMinPriceUseCase: CalculatePizzaMinPriceUseCase
    
    private var pizzas: [Pizza] = []
    
    var onUpdate: (() -> Void)?
    var onError: (() -> Void)?
    var onLoading: ((Bool) -> Void)?
    
    // MARK: - Init
    
    init(
        getCatalogUseCase: GetPizzasCatalogUseCase,
        calculateMinPriceUseCase: CalculatePizzaMinPriceUseCase
    ) {
        self.getCatalogUseCase = getCatalogUseCase
        self.calculateMinPriceUseCase = calculateMinPriceUseCase
    }
    
    // MARK: - Public
    
    func load() {
        onLoading?(true)
        Task {
            do {
                let pizzas = try await getCatalogUseCase.execute()
                await MainActor.run {
                    self.pizzas = pizzas
                    self.onLoading?(false)
                    self.onUpdate?()
                }
            }
            catch {
                await MainActor.run {
                    self.onLoading?(false)
                    self.onError?()
                }
            }
        }
    }
    
    func viewData(at index: Int) -> PizzaCellViewData {
        let pizza = pizzas[index]
        let minPrice = calculateMinPriceUseCase.execute(sizes: pizza.sizes)
        
        return PizzaCellViewData(
            title: pizza.name,
            description: pizza.description,
            minPrice: minPrice,
            imageURL: pizza.img
        )
    }
    
   
    
    func count() -> Int {
        pizzas.count
    }
    
}
