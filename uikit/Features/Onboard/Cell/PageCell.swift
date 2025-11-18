import UIKit

class PageCell: UICollectionViewCell {
    
    var page: Page? {
        didSet {
            guard let p = page else { return }
            
            bearImageView.image = UIImage(named: p.imageName)
            
            let text = NSMutableAttributedString(
                string: p.headerText + "\n\n\n",
                attributes: [.font: UIFont.boldSystemFont(ofSize: 18)]
            )
            text.append(NSAttributedString(
                string: p.bodyText,
                attributes: [
                    .font: UIFont.systemFont(ofSize: 13),
                    .foregroundColor: UIColor.gray
                ]
            ))
            
            descriptionLabel.attributedText = text
        }
    }
    
    private let bearImageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFit
        iv.translatesAutoresizingMaskIntoConstraints = false
        return iv
    }()
    
    private let descriptionLabel: UILabel = {
        let lbl = UILabel()
        lbl.numberOfLines = 0
        lbl.textAlignment = .center
        lbl.translatesAutoresizingMaskIntoConstraints = false
        return lbl
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupLayout()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupLayout() {
        
        let topImageContainer = UIView()
        topImageContainer.translatesAutoresizingMaskIntoConstraints = false
        
        // 🔥 Use contentView, not the cell
        contentView.addSubview(topImageContainer)
        contentView.addSubview(descriptionLabel)
        
        NSLayoutConstraint.activate([
            topImageContainer.topAnchor.constraint(equalTo: contentView.topAnchor),
            topImageContainer.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            topImageContainer.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            topImageContainer.heightAnchor.constraint(equalTo: contentView.heightAnchor, multiplier: 0.5)
        ])
        
        topImageContainer.addSubview(bearImageView)
        NSLayoutConstraint.activate([
            bearImageView.centerXAnchor.constraint(equalTo: topImageContainer.centerXAnchor),
            bearImageView.centerYAnchor.constraint(equalTo: topImageContainer.centerYAnchor),
            bearImageView.heightAnchor.constraint(equalTo: topImageContainer.heightAnchor, multiplier: 0.5)
        ])
        
        NSLayoutConstraint.activate([
            descriptionLabel.topAnchor.constraint(equalTo: topImageContainer.bottomAnchor),
            descriptionLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 24),
            descriptionLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -24),
            descriptionLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor)
        ])
    }
}
