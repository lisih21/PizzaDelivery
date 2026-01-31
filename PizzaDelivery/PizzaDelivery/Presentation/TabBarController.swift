import UIKit
import PizzaDomain

final class TabBarController: UITabBarController {

    private let client: APIClient

    init(client: APIClient) {
        
        self.client = client
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    override func viewDidLoad() {
        super.viewDidLoad()
        setupTabs()
    }

    private func setupTabs() {
        viewControllers = [
            makeCatalog(),
            makeStub(title: "Заказы", icon: "clock"),
            makeStub(title: "Корзина", icon: "trash"),
            makeStub(title: "Профиль", icon: "person")
        ]
        view.backgroundColor = .systemBackground
        
        tabBar.unselectedItemTintColor = .systemGray
        view.tintColor = Colors.systemRed
    }

    private func makeCatalog() -> UIViewController {
        let repo = PizzaRepositoryImpl(client: client)
        let getCatalog = GetPizzasCatalogUseCaseImpl(repository: repo)
        let calculatePrice = CalculatePizzaMinPriceUseCaseImpl()
        let imageURLBuilder = ImageURLBuilder(baseURL: AppConfig.baseimageURL)

        let vm = CatalogViewModel(
            getCatalogUseCase: getCatalog,
            calculateMinPriceUseCase: calculatePrice,
            imageURLBuilder: imageURLBuilder
            
            
        )

        let vc = CatalogViewController(viewModel: vm)
        
        vc.tabBarItem = UITabBarItem(
            title: "Пицца",
            image: UIImage(named: "pizzaNavigation"),
            selectedImage: UIImage(named: "pizzaNavigation"))

    
        tabBar.unselectedItemTintColor = .systemGray
        tabBar.tintColor = Colors.systemRed

        return UINavigationController(rootViewController: vc)
    }

    private func makeStub(title: String, icon: String) -> UIViewController {
        let vc = UIViewController()
        vc.view.backgroundColor = .systemBackground
        vc.title = title
        vc.tabBarItem = UITabBarItem(title: title, image: UIImage(systemName: icon), selectedImage: nil)
        return UINavigationController(rootViewController: vc)
    }
}

