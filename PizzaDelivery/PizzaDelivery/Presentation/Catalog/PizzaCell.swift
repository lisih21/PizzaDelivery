import UIKit
import PizzaDomain
import Kingfisher


final class PizzaCell: UITableViewCell {
    
    static let identifier = String(describing: PizzaCell.self)
    
    private let pizzaImageView = UIImageView()
    private let titleLabel = UILabel()
    private let descriptionLabel = UILabel()
    private let priceLabel = UILabel()
    
    private var imageTask: Task<Void, Never>?
    
    
    private let textStack = UIStackView()
    
    // MARK: - Init
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        configureUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        imageTask?.cancel()
        
        pizzaImageView.image = nil
        titleLabel.text = nil
        descriptionLabel.text = nil
        priceLabel.text = nil
    }
    
    // MARK: - Public
    
    func configure(title: String, description: String, minPrice: Int, imageURL: URL?) {
        imageTask?.cancel()
        imageTask = nil
        
        titleLabel.text = title
        descriptionLabel.text = description
        priceLabel.text = "от \(minPrice) ₽"
        
        pizzaImageView.image = UIImage(named: "pizzaDefault")
        pizzaImageView.tintColor = .systemRed
        
        guard let imageURL else { return }
        
        imageTask = Task { [weak self] in
            do {
                let image = try await ImageLoadingManager.shared.load(from: imageURL)
                guard !Task.isCancelled else { return }
                await MainActor.run { self?.pizzaImageView.image = image }
            } catch {
            }
        }
    }
}
    

// MARK: - Private

private extension PizzaCell {
    
    func configureUI() {
        selectionStyle = .none
        configureImageView()
        configureTextStack()
        layoutUI()
    }
    
    
    func configureImageView() {
            pizzaImageView.translatesAutoresizingMaskIntoConstraints = false
        
            pizzaImageView.contentMode = .scaleAspectFill //
            pizzaImageView.clipsToBounds = true
            pizzaImageView.layer.cornerRadius = 36
        }
    
    
    func configureTextStack() {
            textStack.translatesAutoresizingMaskIntoConstraints = false
        
            textStack.axis = .vertical
            textStack.spacing = 4

            titleLabel.font = .systemFont(ofSize: 17, weight: .semibold)

            descriptionLabel.font = .systemFont(ofSize: 13)
            descriptionLabel.textColor = .secondaryLabel
            descriptionLabel.numberOfLines = 2

            priceLabel.font = .systemFont(ofSize: 15, weight: .medium)

            textStack.addArrangedSubview(titleLabel)
            textStack.addArrangedSubview(descriptionLabel)
            textStack.addArrangedSubview(priceLabel)
        }
    
    
    func layoutUI() {
            contentView.addSubview(pizzaImageView)
            contentView.addSubview(textStack)

            NSLayoutConstraint.activate([
                pizzaImageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
                pizzaImageView.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
                pizzaImageView.widthAnchor.constraint(equalToConstant: 72),
                pizzaImageView.heightAnchor.constraint(equalToConstant: 72),

                textStack.leadingAnchor.constraint(equalTo: pizzaImageView.trailingAnchor, constant: 12),
                textStack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
                textStack.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
                textStack.topAnchor.constraint(greaterThanOrEqualTo: contentView.topAnchor, constant: 12),
                textStack.bottomAnchor.constraint(lessThanOrEqualTo: contentView.bottomAnchor, constant: -12)
        ])
    }
}
