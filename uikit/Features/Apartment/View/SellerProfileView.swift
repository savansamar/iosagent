import UIKit
import SwiftUI

class SellerProfileView: UIView {

    private let profileImageView: UIImageView = {
        let iv = UIImageView()
        iv.image = UIImage(systemName: "person.crop.circle.fill")
        iv.tintColor = .black
        iv.contentMode = .scaleAspectFill
        iv.clipsToBounds = true
        iv.translatesAutoresizingMaskIntoConstraints = false
        iv.widthAnchor.constraint(equalToConstant: 70).isActive = true
        iv.heightAnchor.constraint(equalToConstant: 70).isActive = true
        return iv
    }()

    private let nameLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont(name: "Poppins-Medium", size: 18)
        label.text = "PWC"
        label.textColor = UIColor.propertyButtonBackground
        return label
    }()

    private let memberLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont(name: "Poppins-Regular", size: 14)
        label.textColor = UIColor.propertyButtonBackground
        label.text = "Member since DEC 2017"
        return label
    }()

    private let viewProfileButton: UIButton = {
        let button = UIButton(type: .system)
        let title = "View profile"
        let attributedText = NSAttributedString(
            string: title,
            attributes: [
                .underlineStyle: NSUnderlineStyle.single.rawValue,
                .font: UIFont(name: "Poppins-Bold", size: 16)!,
                .foregroundColor: UIColor.propertyButtonBackground
            ]
        )
        button.setAttributedTitle(attributedText, for: .normal)
        return button
    }()

    private lazy var labelsStackView: UIStackView = {
        let stack = UIStackView(arrangedSubviews: [nameLabel, memberLabel, viewProfileButton])
        stack.axis = .vertical
        stack.alignment = .leading
        stack.spacing = 0
        return stack
    }()

    private lazy var mainStackView: UIStackView = {
        let stack = UIStackView(arrangedSubviews: [profileImageView, labelsStackView])
        stack.axis = .horizontal
        stack.alignment = .center
        stack.spacing = 12
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupView() {
        addSubview(mainStackView)
        
        NSLayoutConstraint.activate([
            mainStackView.topAnchor.constraint(equalTo: topAnchor),
            mainStackView.leadingAnchor.constraint(equalTo: leadingAnchor),
            mainStackView.trailingAnchor.constraint(equalTo: trailingAnchor),
            mainStackView.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
    }
}



struct SellerProfileViewPreview: UIViewRepresentable {
    func makeUIView(context: Context) -> SellerProfileView {
        return SellerProfileView()
    }
    
    func updateUIView(_ uiView: SellerProfileView, context: Context) {
        // Update the view if needed
    }
}

struct SellerProfileView_Previews: PreviewProvider {
    static var previews: some View {
        SellerProfileViewPreview()
            .previewLayout(.sizeThatFits)
            .padding()
    }
}
