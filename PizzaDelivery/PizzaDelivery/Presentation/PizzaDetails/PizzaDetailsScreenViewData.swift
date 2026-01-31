
import Foundation


struct PizzaDetailsScreenViewData {
    let title: String
    let subtitle: String
    let description: String
    let imageURL: URL?

    let sizeTitles: [String]
    let selectedSizeIndex: Int

    let doughTitles: [String]
    let selectedDoughIndex: Int

    let totalPriceText: String
}

struct ToppingItemViewData {
    let title: String
    let priceText: String
    let imageURL: URL?
    let isSelected: Bool
}
