import PizzaDomain
import Foundation

final class PizzaDetailsViewModel {

    private let pizza: Pizza
    private let calculateTotalPriceUseCase: CalculatePizzaTotalPriceUseCase
    private let imageURLBuilder: ImageURLBuilder
    


    var onUpdate: (() -> Void)?

    private var selectedSizeIndex: Int = 0
    private var selectedDoughIndex: Int = 0
    private var selectedToppingTypes: Set<PizzaIngredientType> = []


    
    // MARK: - Init
    init(
        pizza: Pizza,
        imageURLBuilder: 	ImageURLBuilder,
        calculateTotalPriceUseCase: CalculatePizzaTotalPriceUseCase
    ) {
        self.pizza = pizza
        self.imageURLBuilder = imageURLBuilder
        self.calculateTotalPriceUseCase = calculateTotalPriceUseCase
    }
    
    func pizzaImageURL() -> URL? {
        imageURLBuilder.makeURL(from: pizza.img)
    }


    func toppingImageURL(at index: Int) -> URL? {
        imageURLBuilder.makeURL(from: pizza.toppings[index].img)
    }
    


    // MARK: - Public

    func load() {
        onUpdate?()
    }

    func selectSize(at index: Int) {
        selectedSizeIndex = index
        onUpdate?()
    }

    func selectDough(at index: Int) {
        selectedDoughIndex = index
        onUpdate?()
    }
    
    func toppingsCount() -> Int {
        pizza.toppings.count
    }
    
    func toppingViewData(at index: Int) -> ToppingViewData {
        let topping = pizza.toppings[index]

        let price = NSDecimalNumber(decimal: topping.price).intValue
        let selected = selectedToppingTypes.contains(topping.type)

        return ToppingViewData(
            title: title(for: topping.type),
            priceText: "+ \(price) ₽",
            imageURL: imageURLBuilder.makeURL(from: topping.img),
            isSelected: selected
        )
    }



    private func selectedToppings() -> [PizzaIngredient] {
        pizza.toppings.filter { selectedToppingTypes.contains($0.type) }
    }
    
    func toggleTopping(at index: Int) {
            guard index >= 0, index < pizza.toppings.count else { return }
            let type = pizza.toppings[index].type

            if selectedToppingTypes.contains(type) {
                selectedToppingTypes.remove(type)
            } else {
                selectedToppingTypes.insert(type)
            }

            onUpdate?()
        }
    
    func title() -> String {
        pizza.name
    }

    func description() -> String {
        pizza.description
    }

    func subtitle() -> String {
        let size = pizza.sizes[selectedSizeIndex]
        let dough = pizza.doughs[selectedDoughIndex]
        return "\(title(for: size.type)), \(title(for: dough.type))"
    }

    
    func sizeTitles() -> [String] {
        pizza.sizes.map { title(for: $0.type) }
    }
    

    func doughTitles() -> [String] {
        pizza.doughs.map { title(for: $0.type) }
    }

    func selectedSize() -> Int {
        selectedSizeIndex
    }

    func selectedDough() -> Int {
        selectedDoughIndex
    }

    func totalPriceText() -> String {
        let size = pizza.sizes[selectedSizeIndex]
        let dough = pizza.doughs[selectedDoughIndex]
        let total = calculateTotalPriceUseCase.execute(
            size: size,
            dough: dough,
            toppings: []
        )
        return "\(total) ₽"
    }

    // MARK: - Helpers
    
    // MARK: - Titles (mapping Domain -> UI)

        private func title(for type: PizzaSizeType) -> String {
            switch type {
            case .SMALL: return "Маленькая"
            case .MEDIUM: return "Средняя"
            case .LARGE: return "Большая"
            }
        }

        private func title(for type: PizzaDoughType) -> String {
            switch type {
            case .THIN: return "Тонкое"
            case .THICK: return "Традиционное"
            }
        }

        private func title(for type: PizzaIngredientType) -> String {
            // Лёгкий уровень: человекочитаемые названия (можно улучшать позже локализацией)
            switch type {
            case .PINEAPPLE: return "Ананас"
            case .MOZZARELLA: return "Моцарелла"
            case .PEPERONI: return "Пепперони"
            case .GREEN_PEPPER: return "Зелёный перец"
            case .MUSHROOMS: return "Грибы"
            case .BASIL: return "Базилик"
            case .CHEDDAR: return "Чеддер"
            case .PARMESAN: return "Пармезан"
            case .FETA: return "Фета"
            case .HAM: return "Ветчина"
            case .PICKLE: return "Огурчик"
            case .TOMATO: return "Томат"
            case .BACON: return "Бекон"
            case .ONION: return "Лук"
            case .CHILE: return "Чили"
            case .SHRIMPS: return "Креветки"
            case .CHICKEN_FILLET: return "Курица"
            case .MEATBALLS: return "Фрикадельки"
        }
    }
}


