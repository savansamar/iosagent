
import UIKit
import SwiftUI

// MARK: - ApartmentView

final class ApartmentView: UIViewController {
    
    // MARK: - UI Components
    
    private let header = Header()
    private let scrollView = UIScrollView()
    private let detailsView = DetailView()
    private let sellerView = SellerProfileView()
    private let mapView = MapViewComponent()
    
    private let apartmentHorizontalView: ApartmentHorizontalView = {
        let view = ApartmentHorizontalView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private lazy var contentStack: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()
    
    private lazy var sliderVC: ImageSliderViewController = {
        let vc = ImageSliderViewController(items: items)
        vc.onSlideChanged = { [weak self] index in
            guard let self else { return }
            self.slideIndexLabel.text = "\(index + 1)/\(self.items.count)"
        }
        return vc
    }()
    
    private lazy var slideIndexLabel: UILabel = {
        let label = UILabel()
        label.text = "1/\(items.count)"
        label.font = UIFont(name: "Poppins-Medium", size: 14)
        label.textAlignment = .center
        label.backgroundColor = .systemGray2
        label.textColor = .white
        label.layer.cornerRadius = 12
        label.clipsToBounds = true
        return label
    }()
    
    private let priceLabel: UILabel = {
        let label = UILabel()
        label.text = "₹ 66,60,000"
        label.font = UIFont(name: "Poppins-SemiBold", size: 18)
        label.textColor = UIColor.propertyButtonBackground
        return label
    }()
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        let text = "3 BHK LUXURIOUS LIVING"
        
        let attributedString = NSMutableAttributedString(string: text)
        attributedString.addAttribute(
            .kern,
            value: 1,
            range: NSRange(location: 0, length: text.count)
        )
        
        label.attributedText = attributedString
        label.font = UIFont(name: "Poppins-Medium", size: 16)
        label.textColor = UIColor.propertyButtonBackground
        return label
    }()
    
    private let locationIcon: UIImageView = {
        let imageView = UIImageView(image: UIImage(systemName: "mappin.and.ellipse"))
        imageView.tintColor = UIColor.propertyButtonBackground
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.widthAnchor.constraint(equalToConstant: 16).isActive = true
        imageView.heightAnchor.constraint(equalToConstant: 16).isActive = true
        return imageView
    }()
    
    private let locationLabel: UILabel = {
        let label = UILabel()
        label.text = "Palanpur, Surat"
        label.font = UIFont(name: "Poppins-Regular", size: 14)
        label.textColor = .propertyButtonBackground
        return label
    }()
    
    private let dateLabel: UILabel = {
        let label = UILabel()
        label.text = "23 March"
        label.font = UIFont(name: "Poppins-Regular", size: 14)
        label.textColor = .propertyButtonBackground
        return label
    }()
    
    private let bottomStack: UIStackView = {
        let stack = UIStackView()
        stack.translatesAutoresizingMaskIntoConstraints = false
        stack.axis = .horizontal
        stack.spacing = 5
        stack.alignment = .center
        stack.distribution = .fillEqually
        stack.backgroundColor = .white
        stack.isLayoutMarginsRelativeArrangement = true
        stack.layoutMargins = UIEdgeInsets(top: 0, left: 2, bottom: 0, right: 2)
        return stack
    }()
    
    private lazy var chatButton: UIButton = {
        makeActionButton(
            title: "Chat",
            iconName: "message.fill",
            titleColor: .propertyBackground,
            backgroundColor: .propertyButtonBackground
        )
    }()
    
    private lazy var offerButton: UIButton = {
        makeActionButton(
            title: "Make Offer",
            iconName: "tag.fill",
            titleColor: .propertyBackground,
            backgroundColor: .propertyButtonBackground
        )
    }()
    
    // MARK: - Properties
    
    private let items = [
        ImageItem(name: "land-one"),
        ImageItem(name: "land-two"),
        ImageItem(name: "land-three")
    ]
    
    // MARK: - Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
        setupConstraints()
        configureHeader()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        bottomStack.addBorder(sides: [.top], color: .gray, borderWidth: 0.5)
    }
    
    // MARK: - Setup
    
    private func setupView() {
        view.backgroundColor = .white
        chatButton.addTarget(self, action: #selector(onTapChat), for: .touchUpInside)
        offerButton.addTarget(self, action: #selector(onTapOffer), for: .touchUpInside)
        
        // Configure details view
        detailsView.items = DetailItem.detailsData
        
        // Configure apartment horizontal view
        apartmentHorizontalView.apartments = [
            ApartmentModel(name: "LUXURIOUS 3 BHK F..", price: "₹ 46,66,100", imageName: "land-one"),
            ApartmentModel(name: "Modern 2 BHK Apartment", price: "₹ 35,50,000", imageName: "land-one"),
            ApartmentModel(name: "Spacious 4 BHK Villa", price: "₹ 75,00,000", imageName: "land-one")
        ]
        
        // Configure translatesAutoresizingMaskIntoConstraints
        header.translatesAutoresizingMaskIntoConstraints = false
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        sliderVC.view.translatesAutoresizingMaskIntoConstraints = false
        slideIndexLabel.translatesAutoresizingMaskIntoConstraints = false
        mapView.translatesAutoresizingMaskIntoConstraints = false
        apartmentHorizontalView.heightAnchor.constraint(equalToConstant: 280).isActive = true
        
        // Add subviews
        view.addSubview(header)
        view.addSubview(scrollView)
        view.addSubview(bottomStack)
        
        scrollView.addSubview(sliderVC.view)
        scrollView.addSubview(slideIndexLabel)
        scrollView.addSubview(contentStack)
        
        // Setup content stack
        setupContentStack()
        
        // Setup bottom stack
        bottomStack.addArrangedSubview(chatButton)
        bottomStack.addArrangedSubview(offerButton)
        
        // Add child view controller
        addChild(sliderVC)
        sliderVC.didMove(toParent: self)
    }
    
    private func setupContentStack() {
        // Create location row
        let locationStack = UIStackView(arrangedSubviews: [locationIcon, locationLabel])
        locationStack.axis = .horizontal
        locationStack.spacing = 4
        
        let bottomRow = UIStackView(arrangedSubviews: [locationStack, dateLabel])
        bottomRow.axis = .horizontal
        bottomRow.distribution = .equalSpacing
        
        // Create section labels
        let detailsLabel = makeSectionLabel(text: "Details")
        let descriptionLabel = makeSectionLabel(text: "Description")
        let sellerProfileLabel = makeSectionLabel(text: "Seller Profile")
        sellerProfileLabel.font = UIFont(name: "Poppins-SemiBold", size: 18)
        let adLabel = makeSectionLabel(text: "Ad posted at")
        let relatedAdsLabel = makeSectionLabel(text: "Related Ads")
        
        // Create description value
        let descriptionValue = makeSectionLabel(text: """
        Come and live your dream 
        Welcome to a home which offers comfort,
        convenience and modern life style.
        """)
        descriptionValue.numberOfLines = 0
        descriptionValue.font = UIFont(name: "Poppins-Regular", size: 16)
        descriptionValue.textColor = .black
        
        // Add arranged subviews with custom spacing
        contentStack.addArrangedSubview(priceLabel)
        contentStack.setCustomSpacing(2, after: priceLabel)
        
        contentStack.addArrangedSubview(titleLabel)
        contentStack.setCustomSpacing(20, after: titleLabel)
        
        contentStack.addArrangedSubview(bottomRow)
        contentStack.setCustomSpacing(30, after: bottomRow)
        
        contentStack.addArrangedSubview(detailsLabel)
        contentStack.addArrangedSubview(detailsView)
        contentStack.setCustomSpacing(30, after: detailsView)
        
        contentStack.addArrangedSubview(descriptionLabel)
        contentStack.setCustomSpacing(8, after: descriptionLabel)
        contentStack.addArrangedSubview(descriptionValue)
        contentStack.setCustomSpacing(30, after: descriptionValue)
        
        contentStack.addArrangedSubview(sellerProfileLabel)
        contentStack.setCustomSpacing(8, after: sellerProfileLabel)
        contentStack.addArrangedSubview(sellerView)
        contentStack.setCustomSpacing(16, after: sellerView)
        
        contentStack.addArrangedSubview(adLabel)
        contentStack.setCustomSpacing(16, after: adLabel)
        contentStack.addArrangedSubview(mapView)
        contentStack.setCustomSpacing(16, after: mapView)
        
        contentStack.addArrangedSubview(relatedAdsLabel)
        contentStack.addArrangedSubview(apartmentHorizontalView)
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            // Header
            header.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            header.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            header.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            header.heightAnchor.constraint(equalToConstant: 48),
            
            // Scroll view
            scrollView.topAnchor.constraint(equalTo: header.bottomAnchor, constant: 10),
            scrollView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            // Slider
            sliderVC.view.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor, constant: 16),
            sliderVC.view.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor),
            sliderVC.view.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor),
            sliderVC.view.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor),
            sliderVC.view.heightAnchor.constraint(equalToConstant: 250),
            
            // Slide index label
            slideIndexLabel.topAnchor.constraint(equalTo: sliderVC.view.bottomAnchor, constant: 8),
            slideIndexLabel.trailingAnchor.constraint(equalTo: sliderVC.view.trailingAnchor, constant: -16),
            slideIndexLabel.heightAnchor.constraint(equalToConstant: 24),
            slideIndexLabel.widthAnchor.constraint(greaterThanOrEqualToConstant: 50),
            
            // Content stack
            contentStack.topAnchor.constraint(equalTo: slideIndexLabel.bottomAnchor, constant: 20),
            contentStack.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor, constant: 16),
            contentStack.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor, constant: -16),
            contentStack.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor, constant: -32),
            contentStack.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor, constant: -160),
            
            // Bottom stack
            bottomStack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            bottomStack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            bottomStack.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            bottomStack.heightAnchor.constraint(equalToConstant: 100),
            
            // Buttons
            chatButton.heightAnchor.constraint(equalToConstant: 50),
            offerButton.heightAnchor.constraint(equalToConstant: 50)
        ])
    }
    
    private func configureHeader() {
        header.onBackTap = { [weak self] in
            self?.navigationController?.popViewController(animated: true)
        }
    }
    
    // MARK: - Factory Methods
    
    private func makeSectionLabel(text: String) -> UILabel {
        let label = UILabel()
        label.text = text
        label.font = UIFont(name: "Poppins-Medium", size: 18)
        label.textColor = UIColor.propertyButtonBackground
        return label
    }
    
    private func makeActionButton(
        title: String,
        iconName: String? = nil,
        titleColor: UIColor,
        backgroundColor: UIColor,
        font: UIFont = UIFont(name: "Poppins-Medium", size: 18)!
    ) -> UIButton {

        let button = UIButton(type: .system)
        var config = UIButton.Configuration.plain()

        let attributedTitle = NSAttributedString(
            string: title,
            attributes: [
                .font: font,
                .foregroundColor: titleColor
            ]
        )

        config.attributedTitle = AttributedString(attributedTitle)
        config.baseForegroundColor = titleColor
        config.background.backgroundColor = backgroundColor
        config.cornerStyle = .medium
        config.contentInsets = NSDirectionalEdgeInsets(top: 0, leading: 16, bottom: 0, trailing: 16)

        if let iconName {
            config.image = UIImage(systemName: iconName)
            config.imagePadding = 8
        }

        button.configuration = config

        // Fix highlight hiding issue (2025 correct API)
        button.configurationUpdateHandler = { btn in
            guard var updated = btn.configuration else { return }

            // Keep icon color same in all state
            updated.imageColorTransformer = .init { _ in
                return titleColor
            }

            // Keep text same in all states
            updated.titleTextAttributesTransformer = .init { attributes in
                var new = attributes
                new.foregroundColor = titleColor
                return new
            }

            btn.configuration = updated
        }

        return button
    }
}


//MARK: Methods
extension ApartmentView {
    
    func showDeleteAlert() {
            let alert = UIAlertController(
                title: "Delete File?",
                message: "This action cannot be undone.",
                preferredStyle: .alert
            )

            alert.addAction(UIAlertAction(title: "Delete", style: .destructive, handler: { _ in
                print("File Deleted")
            }))

            alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))

            present(alert, animated: true)
        }
    
    @objc private func onTapChat(_ sender: UIButton) {
        sender.animatePress { [weak self] in
            guard let self = self else { return }
            self.showDeleteAlert()
        }
    }

    @objc private func onTapOffer(_ sender: UIButton) {
        sender.animatePress {
            print("Offer Action Triggered AFTER animation")
        }
    }
}



// MARK: - SwiftUI Preview

struct ApartmentView_Preview: PreviewProvider {
    static var previews: some View {
        ApartmentViewRepresentable()
            .ignoresSafeArea()
    }
}

struct ApartmentViewRepresentable: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> ApartmentView {
        ApartmentView()
    }
    
    func updateUIViewController(_ uiViewController: ApartmentView, context: Context) { }
}


