
import UIKit
import PizzaDomain

final class PizzaDetailsViewController: UIViewController {
    private let pizza: Pizza

    init(pizza: Pizza) {
        self.pizza = pizza
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    override func viewDidLoad() {
        super.viewDidLoad()
        
        configureUI()
    }
    
    
    
}

private extension PizzaDetailsViewController {
    
    func configureUI() {
        view.backgroundColor = .systemBackground
        
        title = "Пицца"
        
    }}
