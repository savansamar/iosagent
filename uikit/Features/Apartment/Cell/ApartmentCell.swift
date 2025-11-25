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
    
    private let paddingView: UIView = {
        let v = UIView()
        v.translatesAutoresizingMaskIntoConstraints = false
        return v
    }()
    
    private let mainStack: UIStackView = {
        let stack = UIStackView()
        stack.translatesAutoresizingMaskIntoConstraints = false
        stack.axis = .vertical
        stack.spacing = 10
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
    
    // FIX: Store height constraint for dynamic image resizing
    private var imageHeightConstraint: NSLayoutConstraint?
    
    
    // MARK: - Initialization
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupAppearance()
        setupViews()
        setupConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    
    // MARK: - Setup UI
    
    private func setupAppearance() {
        // Perfect rounded border inside cell
        contentView.layer.cornerRadius = 12
        contentView.layer.masksToBounds = true
        contentView.layer.borderWidth = 0.5
        contentView.layer.borderColor = UIColor.systemGray3.cgColor
        
        backgroundColor = .clear
    }
    
    
    private func setupViews() {
        contentView.addSubview(paddingView)
        paddingView.addSubview(mainStack)
        
        mainStack.addArrangedSubview(cellImageView)
        mainStack.addArrangedSubview(nameLabel)
        mainStack.addArrangedSubview(priceLabel)
    }
    
    
    private func setupConstraints() {
        
        // Padding around content
        NSLayoutConstraint.activate([
            paddingView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 8),
            paddingView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -8),
            paddingView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            paddingView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8),
        ])
        
        // mainStack anchors
        NSLayoutConstraint.activate([
            mainStack.leadingAnchor.constraint(equalTo: paddingView.leadingAnchor),
            mainStack.trailingAnchor.constraint(equalTo: paddingView.trailingAnchor),
            mainStack.topAnchor.constraint(equalTo: paddingView.topAnchor),
            mainStack.bottomAnchor.constraint(equalTo: paddingView.bottomAnchor)
        ])
        
        // FIX: Dynamic image height
        imageHeightConstraint = cellImageView.heightAnchor.constraint(equalToConstant: 150)
        imageHeightConstraint?.isActive = true
        
        // Image width matches stack
        cellImageView.widthAnchor.constraint(equalTo: mainStack.widthAnchor).isActive = true
    }
    
    
    // MARK: - Configure Cell
    
    func configure(with model: ApartmentModel) {
        nameLabel.text = model.name
        priceLabel.text = model.price
        
        if let img = model.imageName {
            cellImageView.image = UIImage(named: img)
        } else {
            cellImageView.image = UIImage(named: "land-one")
        }
        
        if let height = model.imageHeight {
            imageHeightConstraint?.constant = height
        }
    }
    
    
    override func prepareForReuse() {
        super.prepareForReuse()
        nameLabel.text = nil
        priceLabel.text = nil
        cellImageView.image = nil
        imageHeightConstraint?.constant = 150
    }
}




// MARK: - Preview

struct ApartmentCellPreview: UIViewRepresentable {
    func makeUIView(context: Context) -> UIView {
        let cell = ApartmentCell(frame: CGRect(x: 0, y: 0, width: 200, height: 250))
        cell.configure(with: ApartmentModel(name: "LUXURIOUS 3 BHK", price: "₹ 46,66,100", imageName: "land-one", imageHeight: 150))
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
