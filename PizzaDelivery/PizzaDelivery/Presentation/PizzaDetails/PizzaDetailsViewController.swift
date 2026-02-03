import UIKit
import PizzaDomain


final class PizzaDetailsViewController: UIViewController {


    private let viewModel: PizzaDetailsViewModel

    private var toppingsHeightConstraint: NSLayoutConstraint?
    private var pizzaImageTask: Task<Void, Never>?


    // MARK: UI: Scroll + Containers

    private let scrollView = UIScrollView()
    private let contentView = UIView()
    private let stackView = UIStackView()

    // MARK: UI: Header

    private let imageView = UIImageView()
    private let titleLabel = UILabel()
    private let subtitleLabel = UILabel()
    private let descriptionLabel = UILabel()
    private let activity = UIActivityIndicatorView(style: .medium)

    // MARK: UI: Selectors

    private let sizeTitleLabel = UILabel()
    private let sizeControl = UISegmentedControl(items: [])

    private let doughTitleLabel = UILabel()
    private let doughControl = UISegmentedControl(items: [])

    // MARK: UI: Toppings

    private let toppingsTitleLabel = UILabel()

    private lazy var toppingsCollectionView: UICollectionView = {
        let collection = UICollectionView(
            frame: .zero,
            collectionViewLayout: createToppingsLayout()
        )

        collection.register(ToppingCell.self,
                            forCellWithReuseIdentifier: ToppingCell.identifier)
        collection.dataSource = self
        collection.delegate = self

        collection.isScrollEnabled = false
        collection.backgroundColor = .systemBackground
        collection.translatesAutoresizingMaskIntoConstraints = false

        return collection
    }()

    // MARK: Init

    init(viewModel: PizzaDetailsViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        bindViewModel()
        configureUI()
        viewModel.load()
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        updateToppingsCollectionHeight()
    }
}

// MARK: - Bind / Render

private extension PizzaDetailsViewController {

    func bindViewModel() {
        viewModel.onUpdate = { [weak self] in
            self?.render()
        }
    }

    func render() {
        titleLabel.text = viewModel.title()
        subtitleLabel.text = viewModel.subtitle()
        descriptionLabel.text = viewModel.description()

        reloadSegments()
        loadPizzaImage()


        toppingsCollectionView.reloadData()
        updateToppingsCollectionHeight()
    }

    func reloadSegments() {
        
        // Size
        sizeControl.removeAllSegments()
        let sizes = viewModel.sizeTitles()
        for (i, title) in sizes.enumerated() {
            sizeControl.insertSegment(withTitle: title, at: i, animated: false)
        }
        sizeControl.selectedSegmentIndex = viewModel.selectedSize()

        // Dough
        doughControl.removeAllSegments()
        let doughs = viewModel.doughTitles()
        for (i, title) in doughs.enumerated() {
            doughControl.insertSegment(withTitle: title, at: i, animated: false)
        }
        doughControl.selectedSegmentIndex = viewModel.selectedDough()
    }
    
    private func loadPizzaImage() {
        pizzaImageTask?.cancel()
        pizzaImageTask = nil

        imageView.image = UIImage(named: "pizzaDefault")
        imageView.tintColor = .systemRed

        guard let url = viewModel.pizzaImageURL() else { return }

        pizzaImageTask = Task { [weak self] in
            
            do {
                let image = try await ImageLoadingManager.shared.load(from: url)
                guard !Task.isCancelled else { return }
                await MainActor.run {
                    self?.imageView.image = image
                }
            } catch {
            }
        }
    }

}

// MARK: - UI Setup

private extension PizzaDetailsViewController {

    func configureUI() {
        view.backgroundColor = .systemBackground
        title = "Пицца"

        configureScrollContainer()
        configureStackView()

        configureHeaderSection()
        configureSizeSection()
        configureDoughSection()
        configureToppingsSection()
    }

    // MARK: Scroll container

    func configureScrollContainer() {
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentView.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(scrollView)
        scrollView.addSubview(contentView)

        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            contentView.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor),


            contentView.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor)
        ])
    }

    // MARK: Stack

    func configureStackView() {
        stackView.axis = .vertical
        stackView.spacing = 16
        stackView.translatesAutoresizingMaskIntoConstraints = false

        contentView.addSubview(stackView)

        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 16),
            stackView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            stackView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            stackView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -16)
        ])
    }

    // MARK: Sections

    func configureHeaderSection() {
        imageView.contentMode = .scaleAspectFit
        imageView.clipsToBounds = true
        imageView.heightAnchor.constraint(equalToConstant: 220).isActive = true

        titleLabel.font = .systemFont(ofSize: 26, weight: .bold)
        titleLabel.numberOfLines = 0

        subtitleLabel.font = .systemFont(ofSize: 14, weight: .regular)
        subtitleLabel.textColor = .secondaryLabel
        subtitleLabel.numberOfLines = 0

        descriptionLabel.font = .systemFont(ofSize: 14, weight: .regular)
        descriptionLabel.textColor = .secondaryLabel
        descriptionLabel.numberOfLines = 0

        stackView.addArrangedSubview(imageView)
        stackView.addArrangedSubview(titleLabel)
        stackView.addArrangedSubview(subtitleLabel)
        stackView.addArrangedSubview(descriptionLabel)
    }

    func configureSizeSection() {
        sizeTitleLabel.text = "Размер"
        sizeTitleLabel.font = .systemFont(ofSize: 16, weight: .semibold)

        stackView.addArrangedSubview(sizeTitleLabel)
        stackView.addArrangedSubview(sizeControl)

        sizeControl.addTarget(self, action: #selector(didChangeSize), for: .valueChanged)
    }

    func configureDoughSection() {
        doughTitleLabel.text = "Тесто"
        doughTitleLabel.font = .systemFont(ofSize: 16, weight: .semibold)

        stackView.addArrangedSubview(doughTitleLabel)
        stackView.addArrangedSubview(doughControl)

        doughControl.addTarget(self, action: #selector(didChangeDough), for: .valueChanged)
    }

    func configureToppingsSection() {
        toppingsTitleLabel.text = "Добавить по вкусу"
        toppingsTitleLabel.font = .systemFont(ofSize: 16, weight: .semibold)

        toppingsHeightConstraint = toppingsCollectionView.heightAnchor.constraint(equalToConstant: 1)
        toppingsHeightConstraint?.isActive = true

        stackView.addArrangedSubview(toppingsTitleLabel)
        stackView.addArrangedSubview(toppingsCollectionView)
    }
}



private extension PizzaDetailsViewController {

    func createToppingsLayout() -> UICollectionViewFlowLayout {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        layout.minimumInteritemSpacing = 8
        layout.minimumLineSpacing = 12
        layout.sectionInset = UIEdgeInsets(top: 2, left: 2, bottom: 2, right: 2)
        return layout
    }

    func updateToppingsCollectionHeight() {
        toppingsCollectionView.layoutIfNeeded()
        let height = toppingsCollectionView.collectionViewLayout.collectionViewContentSize.height
        toppingsHeightConstraint?.constant = max(1, height)
    }
}

// MARK: - Actions

private extension PizzaDetailsViewController {

    @objc func didChangeSize() {
        viewModel.selectSize(at: sizeControl.selectedSegmentIndex)
    }

    @objc func didChangeDough() {
        viewModel.selectDough(at: doughControl.selectedSegmentIndex)
    }
}

// MARK: - UICollectionViewDataSource

extension PizzaDetailsViewController: UICollectionViewDataSource {

    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        viewModel.toppingsCount()
    }

    func collectionView(
        _ collectionView: UICollectionView,
        cellForItemAt indexPath: IndexPath
    ) -> UICollectionViewCell {

        guard let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: ToppingCell.identifier,
            for: indexPath
        ) as? ToppingCell else {
            return UICollectionViewCell()
        }

        let item = viewModel.toppingViewData(at: indexPath.item)

        cell.configure(
            title: item.title,
            priceText: item.priceText,
            imageURL: item.imageURL,
            isSelected: item.isSelected
        )

        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        viewModel.toggleTopping(at: indexPath.item)
    }

}

// MARK: - UICollectionViewDelegateFlowLayout

extension PizzaDetailsViewController: UICollectionViewDelegateFlowLayout {

    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        let columns: CGFloat = 2
        
        guard let layout = collectionViewLayout as? UICollectionViewFlowLayout else {
             return .zero
         }
        
        let horizontalInsets = layout.sectionInset.left + layout.sectionInset.right
        let spacing = layout.minimumInteritemSpacing * (columns - 1)

        let availableWidth = collectionView.bounds.width
               - horizontalInsets
               - spacing

        let itemWidth = floor(availableWidth / columns)

        return CGSize(width: itemWidth, height: 96)
    }
}
