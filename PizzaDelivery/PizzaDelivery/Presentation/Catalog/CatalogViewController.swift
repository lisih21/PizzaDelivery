

import UIKit
import PizzaDomain

final class CatalogViewController: UIViewController {
    
    private let viewModel: CatalogViewModel
    private let tableView = UITableView(frame: .zero, style: .grouped)
    private let activity = UIActivityIndicatorView(style: .medium)


    // MARK: - Init
    init(viewModel: CatalogViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)

    }
        
        
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Public

    override func viewDidLoad() {
        super.viewDidLoad()
        bindViewModel()
        viewModel.load()
        
        configureUI()
    
    }
    // MARK: - Private

    private func configureTableView() {
        
        tableView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(tableView)
        

        tableView.dataSource = self
        tableView.delegate = self
        tableView.register(PizzaCell.self, forCellReuseIdentifier: PizzaCell.identifier)
        tableView.rowHeight = 96
        tableView.separatorInset = UIEdgeInsets(top: 0, left: 16 + 72 + 12, bottom: 0, right: 16)

        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
            ])
    }
}
    
extension CatalogViewController {
        
    func configureUI() {
        view.backgroundColor = .systemBackground
        title = "Пицца"
        
        configureTableView()

    }
}

extension CatalogViewController {
    
    func bindViewModel() {

        viewModel.onUpdate = { [weak self] in
            self?.tableView.reloadData()
        }

        viewModel.onLoading = { [weak self] isLoading in
            guard let self else { return }
            isLoading
            ? self.activity.startAnimating()
            : self.activity.stopAnimating()
        }

        viewModel.onError = { [weak self] in
            guard let self else { return }
            let alert = UIAlertController(
                title: "Ошибка",
                message: "Не удалось загрузить каталог",
                preferredStyle: .alert
            )
            alert.addAction(UIAlertAction(title: "Ок", style: .default))
            self.present(alert, animated: true)
        }
    }

}


extension CatalogViewController: UITableViewDataSource, UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        viewModel.count()
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        guard let cell = tableView.dequeueReusableCell(withIdentifier: PizzaCell.identifier, for: indexPath) as? PizzaCell
        else {	return UITableViewCell()}
        
        let data = viewModel.viewData(at: indexPath.row)
        cell.configure(
            title: data.title,
            description: data.description,
            minPrice: data.minPrice,
            imageURL: data.imageURL
                  )
        

        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        
        let pizza = viewModel.pizza(at: indexPath.row)
        openDetails(for: pizza)
    }
    
    private func openDetails(for pizza: Pizza) {
        
        let imageURLBuilder = ImageURLBuilder(baseURL: AppConfig.baseimageURL)

        
        let viewModel = PizzaDetailsViewModel(
            pizza: pizza,
            imageURLBuilder: imageURLBuilder,
            calculateTotalPriceUseCase: CalculatePizzaTotalPriceUseCaseImpl()
        )

        let vc = PizzaDetailsViewController(viewModel: viewModel)
        navigationController?.pushViewController(vc, animated: true)
    }

}
