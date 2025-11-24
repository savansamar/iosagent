//
//  ApartmentCell.swift
//  uikit
//
//  Created by MACM72 on 24/11/25.
//

import UIKit
import SwiftUI

class ApartmentCell: UICollectionViewCell {
    
    static let reuseIdentifier = "ApartmentCell"
    
    // MARK: - UI Components
    
    private let mainStack: UIStackView = {
        let stack = UIStackView()
        stack.translatesAutoresizingMaskIntoConstraints = false
        stack.axis = .vertical
        stack.spacing = 0
        stack.distribution = .fill
        stack.alignment = .fill
        return stack
    }()
    
    private let cellImageView: UIImageView = {
        let iv = UIImageView()
        iv.translatesAutoresizingMaskIntoConstraints = false
        iv.contentMode = .scaleAspectFill
        iv.clipsToBounds = true
        iv.layer.cornerRadius = 8
        iv.backgroundColor = .systemGray5
        return iv
    }()
    
    private let nameLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont(name: "Poppins-Medium", size: 16)
        label.textColor = .label
        label.textAlignment = .left
        label.numberOfLines = 1
        return label
    }()
    
    private let priceLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 14, weight: .semibold)
        label.textColor = .systemGreen
        label.textAlignment = .left
        return label
    }()
    
    // Store constraint reference for dynamic updates
    private var imageHeightConstraint: NSLayoutConstraint?
    
    // MARK: - Initialization
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupViews()
        setupConstraints()
        setupAppearance()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Setup Methods
    
    private func setupViews() {
        contentView.addSubview(mainStack)
        mainStack.addArrangedSubview(cellImageView)
        mainStack.setCustomSpacing(10, after:cellImageView)
        mainStack.addArrangedSubview(nameLabel)
        mainStack.setCustomSpacing(10, after:nameLabel)
        mainStack.addArrangedSubview(priceLabel)
    }
    
    private func setupConstraints() {
        // Image height constraint (can be updated later)
        imageHeightConstraint = cellImageView.heightAnchor.constraint(equalToConstant: 150)
        imageHeightConstraint?.isActive = true
        
        NSLayoutConstraint.activate([
            mainStack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 0),
            mainStack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: 0),
            mainStack.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 0),
            // Removed bottomAnchor - this allows content to stick to top
            
            // Image width equal to stack
            cellImageView.widthAnchor.constraint(equalTo: mainStack.widthAnchor),
        ])
    }
    
    private func setupAppearance() {
        contentView.backgroundColor = .systemBackground
        contentView.layer.cornerRadius = 12
        contentView.layer.masksToBounds = true
        
        // Optional: Add shadow to cell (commented out as it requires clipsToBounds = false)
        // layer.shadowColor = UIColor.black.cgColor
        // layer.shadowOffset = CGSize(width: 0, height: 2)
        // layer.shadowRadius = 4
        // layer.shadowOpacity = 0.1
        // layer.masksToBounds = false
    }
    
    // MARK: - Configuration
    
    func configure(with model: ApartmentModel) {
        nameLabel.text = model.name
        priceLabel.text = model.price
        
        // Set image
        if let imageName = model.imageName {
            cellImageView.image = UIImage(named: imageName)
        } else {
            cellImageView.image = UIImage(named: "land-one") // default
        }
        
        // Update image height if specified
        if let height = model.imageHeight {
            imageHeightConstraint?.constant = height
        }
    }
    
    // Alternative simple configuration
    func configure(name: String, price: String? = nil, imageName: String? = nil, imageHeight: CGFloat? = nil) {
        nameLabel.text = name
        priceLabel.text = price
        
        if let imgName = imageName {
            cellImageView.image = UIImage(named: imgName)
        }
        
        if let height = imageHeight {
            imageHeightConstraint?.constant = height
        }
        
        priceLabel.isHidden = price == nil
    }
    
    // MARK: - Reuse
    
    override func prepareForReuse() {
        super.prepareForReuse()
        cellImageView.image = nil
        nameLabel.text = nil
        priceLabel.text = nil
        priceLabel.isHidden = false
        imageHeightConstraint?.constant = AppConstants.screenHeight() * 0.2 // reset to default
    }
}


struct ApartmentCellPreview: UIViewRepresentable {
    func makeUIView(context: Context) -> UIView {
        let cell = ApartmentCell(frame: CGRect(x: 0, y: 0, width: 200, height: 250))
        cell.configure(name: "LUXURIOUS 3 BHK F..", price: "₹ 46,66,100", imageName: "land-one")
        return cell
    }
    
    func updateUIView(_ uiView: UIView, context: Context) {}
}

struct ApartmentCellPreviewProvider: PreviewProvider {
    static var previews: some View {
        ApartmentCellPreview()
            .previewLayout(.fixed(width: 200, height: 250))
            .padding()
    }
}
