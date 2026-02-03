import UIKit

final class ToppingCell: UICollectionViewCell {
    
    static let identifier = String(describing: ToppingCell.self)
    
    
    private let titleLabel = UILabel()
    private let priceLabel = UILabel()
    private let imageView = UIImageView()
    
    private var imageTask: Task<Void, Never>?
    
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        configureUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    
    override func prepareForReuse() {
        super.prepareForReuse()
        imageTask?.cancel()
        imageTask = nil
        imageView.image = nil
        titleLabel.text = nil
        priceLabel.text = nil
    }
    
    func configure(
        title: String,
        priceText: String,
        imageURL: URL?,
        isSelected: Bool
    ) {
        imageTask?.cancel()
        imageTask = nil
        
        titleLabel.text = title
        priceLabel.text = priceText
        
        contentView.backgroundColor = isSelected
        ? UIColor.systemRed.withAlphaComponent(0.1)
        : .secondarySystemBackground
        
        imageView.image = UIImage(named: "pizzaDefault")
        imageView.tintColor = .systemRed
        
        guard let imageURL else { return }
        
        imageTask = Task { [weak self] in
            do {
                let image = try await ImageLoadingManager.shared.load(from: imageURL)
                guard !Task.isCancelled else { return }
                await MainActor.run {
                    self?.imageView.image = image
                }
            } catch {
            }
        }
    }
    
    private func configureUI() {
        contentView.layer.cornerRadius = 16
        contentView.clipsToBounds = true
        
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        
        titleLabel.font = .systemFont(ofSize: 13, weight: .medium)
        titleLabel.numberOfLines = 2
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        
        priceLabel.font = .systemFont(ofSize: 12)
        priceLabel.textColor = .secondaryLabel
        priceLabel.translatesAutoresizingMaskIntoConstraints = false
        
        contentView.addSubview(imageView)
        contentView.addSubview(titleLabel)
        contentView.addSubview(priceLabel)
        
        NSLayoutConstraint.activate([
            imageView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 10),
            imageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 10),
            imageView.widthAnchor.constraint(equalToConstant: 40),
            imageView.heightAnchor.constraint(equalToConstant: 40),
            
            titleLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 10),
            titleLabel.leadingAnchor.constraint(equalTo: imageView.trailingAnchor, constant: 8),
            titleLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -10),
            
            priceLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 4),
            priceLabel.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            priceLabel.trailingAnchor.constraint(equalTo: titleLabel.trailingAnchor)
        ])
    }
}
