
import UIKit
import SwiftUI


class ApartmentView: UIViewController {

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
    
    private let items = [
        ImageItem(name: "land-one"),
        ImageItem(name: "land-two"),
        ImageItem(name: "land-three")
    ]
    
    private lazy var contentStack: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()
    
    private lazy var sliderVC: ImageSliderViewController = {
        let vc = ImageSliderViewController(items: items)
        vc.onSlideChanged = { [weak self] index in
            guard let self = self else { return }
            self.slidexIndex.text = "\(index + 1)/\(self.items.count)"
        }
        return vc
    }()
    
    lazy var slidexIndex: UILabel = {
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
        label.font = UIFont(name: "Poppins-SemiBold", size: 16)
        label.textColor = UIColor.propertyButtonBackground
        return label
    }()
    
    func makeLabel(text: String) -> UILabel {
        let label = UILabel()
        label.text = text
        label.font = UIFont(name: "Poppins-Medium", size: 18)
        label.textColor = UIColor.propertyButtonBackground
        return label
    }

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
        let iv = UIImageView(image: UIImage(systemName: "mappin.and.ellipse"))
        iv.tintColor = UIColor.propertyButtonBackground
        iv.contentMode = .scaleAspectFit
        iv.translatesAutoresizingMaskIntoConstraints = false
        iv.widthAnchor.constraint(equalToConstant: 16).isActive = true
        iv.heightAnchor.constraint(equalToConstant: 16).isActive = true
        return iv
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
    
    let bottomStack: UIStackView = {
        let stack = UIStackView()
        stack.translatesAutoresizingMaskIntoConstraints = false
        stack.axis = .horizontal
        stack.spacing = 5
        stack.alignment = .center
        stack.distribution = .fillEqually
        stack.backgroundColor = .white
        
        // Enable layout margins
        stack.isLayoutMarginsRelativeArrangement = true
        stack.layoutMargins = UIEdgeInsets(top: 0, left: 2, bottom: 0, right: 2)
        return stack
    }()

    lazy var chatButton: UIButton = {
        return makeActionButton(
            title: "Chat",
            iconName: "message.fill",
            titleColor: .propertyBackground,
            backgroundColor: .propertyButtonBackground
        )
    }()

    lazy var offerButton: UIButton = {
        return makeActionButton(
            title: "Make Offer",
            iconName: "tag.fill",
            titleColor: .propertyBackground,
            backgroundColor: .propertyButtonBackground
        )
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        setUp()
        setConstraints()
        handleHeader()
        
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        bottomStack.addBorder(sides: [.top], color: .gray, borderWidth: 0.5)
    }
    
  
    func makeActionButton(title: String,
                          iconName: String? = nil, // optional
                          titleColor: UIColor,
                          backgroundColor: UIColor,
                          font: UIFont = UIFont(name: "Poppins-Medium", size: 18)!) -> UIButton {
        
        let button = UIButton(type: .system)
        
        var config = UIButton.Configuration.plain()
        
        // Use NSAttributedString directly for title
        let attrTitle = NSAttributedString(
            string: title,
            attributes: [
                .font: font,
                .foregroundColor: titleColor
            ]
        )
        
        config.attributedTitle = AttributedString(attrTitle) // UIButtonConfiguration supports AttributedString
        config.baseForegroundColor = titleColor              // ensures icon uses same color
        
        // Background & corner
        config.background.backgroundColor = backgroundColor
        config.cornerStyle = .medium
        
        // Padding
        config.contentInsets = NSDirectionalEdgeInsets(top: 0, leading: 16, bottom: 0, trailing: 16)
        
        // Optional icon
        if let iconName {
            config.image = UIImage(systemName: iconName)
            config.imagePadding = 8
        }
        
        button.configuration = config
        return button
    }


    // MARK: Setup UI
    private func setUp() {
        
        apartmentHorizontalView.apartments = [
            ApartmentModel(name: "LUXURIOUS 3 BHK F..", price: "₹ 46,66,100", imageName: "land-one"),
            ApartmentModel(name: "Modern 2 BHK Apartment", price: "₹ 35,50,000", imageName: "land-one"),
            ApartmentModel(name: "Spacious 4 BHK Villa", price: "₹ 75,00,000", imageName: "land-one")
        ]
        
        header.translatesAutoresizingMaskIntoConstraints = false
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        sliderVC.view.translatesAutoresizingMaskIntoConstraints = false
        slidexIndex.translatesAutoresizingMaskIntoConstraints = false
        mapView.translatesAutoresizingMaskIntoConstraints = false
        apartmentHorizontalView.heightAnchor.constraint(equalToConstant: 280).isActive = true

        
        detailsView.items = DetailItem.detailsData
//        let detailHeight = CGFloat(DetailItem.detailsData.count) * DetailItem.rowHeight
//        detailsView.heightAnchor.constraint(equalToConstant: detailHeight).isActive = true
//        detailsView.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(header)
        view.addSubview(scrollView)
        view.addSubview(bottomStack)
      
        //sliderVC is a view controller, not a view.
        scrollView.addSubview(sliderVC.view)
        scrollView.addSubview(slidexIndex)
        scrollView.addSubview(contentStack)
        
        

        // LOCATION ROW
        let locationStack = UIStackView(arrangedSubviews: [locationIcon, locationLabel])
        locationStack.axis = .horizontal
        locationStack.spacing = 4

        // FULL BOTTOM ROW (location left | date right)
        let bottomRow = UIStackView(arrangedSubviews: [locationStack, dateLabel])
        bottomRow.axis = .horizontal
        bottomRow.distribution = .equalSpacing
        
        let detailsLabel = makeLabel(text: "Details")
        let descrptionLabel = makeLabel(text: "Description")
        let sellerProfileLable = makeLabel(text: "Seller Profile")
        let AdLabel = makeLabel(text: "Ad posted at")
        let relatedADS = makeLabel(text: "Related Ads")
        
        sellerProfileLable.font = UIFont(name: "Poppins-SemiBold", size: 18)
        
        let descrptionValue = makeLabel(text: """
        Come and live your dream 
        Welcome to a home which offers comfort,
        convenience and modern life style.
        """)
        descrptionValue.numberOfLines = 0
        descrptionValue.font = UIFont(name: "Poppins-Regular", size: 16)
        descrptionValue.textColor = UIColor.black
        
        
        
        contentStack.addArrangedSubview(priceLabel)
        contentStack.setCustomSpacing(2, after: priceLabel)
        contentStack.addArrangedSubview(titleLabel)
        contentStack.setCustomSpacing(20, after: titleLabel)
        contentStack.addArrangedSubview(bottomRow)
        contentStack.addArrangedSubview(detailsLabel)
        contentStack.setCustomSpacing(30, after: bottomRow)
        contentStack.addArrangedSubview(detailsView)
        contentStack.addArrangedSubview(descrptionLabel)
        contentStack.setCustomSpacing(30, after: detailsView)
        contentStack.addArrangedSubview(descrptionValue)
        contentStack.setCustomSpacing(8, after: descrptionLabel)
        
        contentStack.addArrangedSubview(sellerProfileLable)
        contentStack.setCustomSpacing(30, after:descrptionValue)
        
        contentStack.addArrangedSubview(sellerView)
        contentStack.setCustomSpacing(8, after:sellerProfileLable)
        
        contentStack.addArrangedSubview(AdLabel)
        contentStack.setCustomSpacing(16, after:sellerView)
        
        contentStack.addArrangedSubview(mapView)
        contentStack.setCustomSpacing(16, after:AdLabel)
        
        contentStack.addArrangedSubview(relatedADS)
        contentStack.setCustomSpacing(16, after:mapView)
        contentStack.addArrangedSubview(apartmentHorizontalView)
        
        bottomStack.addArrangedSubview(chatButton)
        bottomStack.addArrangedSubview(offerButton)

        // Add stack to view
        
        
        addChild(sliderVC)
        sliderVC.didMove(toParent: self)
    }
  
    private func setConstraints() {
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
            
            contentStack.topAnchor.constraint(equalTo: slidexIndex.bottomAnchor, constant: 20),
            contentStack.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor, constant: 16),
            contentStack.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor, constant: -16),
            contentStack.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor, constant: -32),
            contentStack.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor,
                                                 constant: -160),
            
            // Slider
            sliderVC.view.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor, constant: 16),
            sliderVC.view.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor),
            sliderVC.view.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor),
            sliderVC.view.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor),
            sliderVC.view.heightAnchor.constraint(equalToConstant: 250),
            
            // Slide index label (top-right of slider)
            slidexIndex.topAnchor.constraint(equalTo: sliderVC.view.bottomAnchor, constant: 8),
            slidexIndex.trailingAnchor.constraint(equalTo: sliderVC.view.trailingAnchor, constant: -16),
            slidexIndex.heightAnchor.constraint(equalToConstant: 24),
            slidexIndex.widthAnchor.constraint(greaterThanOrEqualToConstant: 50),
            
            bottomStack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            bottomStack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            bottomStack.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            bottomStack.heightAnchor.constraint(equalToConstant: 100),
            
            chatButton.heightAnchor.constraint(equalToConstant: 50),
            offerButton.heightAnchor.constraint(equalToConstant: 50)
        ])
    }
    
    private func handleHeader() {
        header.onBackTap = { [weak self] in
            self?.navigationController?.popViewController(animated: true)
        }
    }
}




struct ApartmentView_Preview: PreviewProvider {
    static var previews: some View {
        ApartmentViewRepresentable()
            .ignoresSafeArea() // optional
    }
}

struct ApartmentViewRepresentable: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> ApartmentView {
        ApartmentView()
    }

    func updateUIViewController(_ uiViewController: ApartmentView, context: Context) { }
}
