//
//  ApartmentView.swift
//  uikit
//
//  Created by MACM72 on 19/11/25.
//

import UIKit
import SwiftUI

class Header: UIView {

    // CALLBACK to Parent VC
    var onBackTap: (() -> Void)?

    private let stack = UIStackView()
    private let rightStack = UIStackView()
    private var backIcon: UIImageView!
    private var shareIcon: UIImageView!
    private var favIcon: UIImageView!
    
    
    // MARK: Helper function to create icons
    private func makeIcon(name: String , size: CGFloat = 24) -> UIImageView {
        let iv = UIImageView()
        iv.image = UIImage(systemName: name)
        iv.tintColor = .black
        iv.contentMode = .scaleAspectFit
        iv.translatesAutoresizingMaskIntoConstraints = false
        iv.widthAnchor.constraint(equalToConstant: size).isActive = true
        iv.heightAnchor.constraint(equalToConstant: size).isActive = true
        iv.isUserInteractionEnabled = true // IMPORTANT
        return iv
    }

    override init(frame: CGRect) {
        super.init(frame: frame)
        setUp()
        setConstraints()
        setupBackTap()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setUp()
        setConstraints()
        setupBackTap()
    }
    
    override func layoutSubviews() {
           super.layoutSubviews()
        addBorder(sides: [.bottom], color: .gray, borderWidth: 0.2)
    }

    // MARK: Setup UI
    private func setUp(){
        stack.axis = .horizontal
        stack.distribution = .equalSpacing
        stack.translatesAutoresizingMaskIntoConstraints = false
        stack.isLayoutMarginsRelativeArrangement = true
        stack.layoutMargins = UIEdgeInsets(top: 0, left: 16, bottom: 0, right: 16)

        rightStack.axis = .horizontal
        rightStack.spacing = 12
        rightStack.translatesAutoresizingMaskIntoConstraints = false

        // CREATE ICONS USING makeIcon()
        backIcon = makeIcon(name: "chevron.backward", size: 16)
        shareIcon = makeIcon(name: "square.and.arrow.up")
        favIcon = makeIcon(name: "heart")

        rightStack.addArrangedSubview(shareIcon)
        rightStack.addArrangedSubview(favIcon)

        stack.addArrangedSubview(backIcon)
        stack.addArrangedSubview(rightStack)

        addSubview(stack)
    }

    private func setConstraints(){
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: topAnchor),
            stack.leadingAnchor.constraint(equalTo: leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: trailingAnchor),
            stack.bottomAnchor.constraint(equalTo: bottomAnchor),
        ])
    }

    // MARK: Tap Handler
    private func setupBackTap() {
        let tap = UITapGestureRecognizer(target: self, action: #selector(backPressed))
        backIcon.addGestureRecognizer(tap)
    }

    @objc private func backPressed() {
        UIView.animate(withDuration: 0.08, animations: {
            self.backIcon.transform = CGAffineTransform(scaleX: 0.8, y: 0.8)
        }) { _ in
            UIView.animate(withDuration: 0.08) {
                self.backIcon.transform = .identity
            }
        }
        onBackTap?()
    }
}



class ApartmentView: UIViewController {

    private let header = Header()
    private let scrollView = UIScrollView()
    
    private let items = [
        ImageItem(name: "land-one"),
        ImageItem(name: "land-two"),
        ImageItem(name: "land-three")
    ]
    
    private lazy var contentStack: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.translatesAutoresizingMaskIntoConstraints = false
        stack.layer.borderColor = UIColor.red.cgColor
        stack.layer.borderWidth = 2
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
        label.font = UIFont(name: "Poppins-SemiBold", size: 20)
        label.textColor = UIColor.propertyButtonBackground
        return label
    }()

    private let titleLabel: UILabel = {
        let label = UILabel()
        let text = "3 BHK LUXURIOUS LIVING"
        //MARK: // ← letter spacing (adjust as needed)
        let attributedString = NSMutableAttributedString(string: text)
            attributedString.addAttribute(
                .kern,
                value: 1,
                range: NSRange(location: 0, length: text.count)
            )

        label.attributedText = attributedString
        label.font = UIFont(name: "Poppins-Medium", size: 18)
        label.textColor = UIColor.propertySubtitleText
        return label
    }()

    private let locationIcon: UIImageView = {
        let iv = UIImageView(image: UIImage(systemName: "mappin.and.ellipse"))
        iv.tintColor = .darkGray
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
        label.textColor = .darkGray
        return label
    }()

    private let dateLabel: UILabel = {
        let label = UILabel()
        label.text = "23 March"
        label.font = UIFont(name: "Poppins-Regular", size: 14)
        label.textColor = .darkGray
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
        header.translatesAutoresizingMaskIntoConstraints = false
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        sliderVC.view.translatesAutoresizingMaskIntoConstraints = false
        slidexIndex.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(header)
        view.addSubview(scrollView)
        view.addSubview(bottomStack)
      
        
        //sliderVC is a view controller, not a view.
        scrollView.addSubview(sliderVC.view)
        scrollView.addSubview(slidexIndex)
        scrollView.addSubview(contentStack)
        
        contentStack.addArrangedSubview(priceLabel)
        contentStack.setCustomSpacing(2, after: priceLabel)
        contentStack.addArrangedSubview(titleLabel)
        contentStack.setCustomSpacing(20, after: titleLabel)

        // LOCATION ROW
        let locationStack = UIStackView(arrangedSubviews: [locationIcon, locationLabel])
        locationStack.axis = .horizontal
        locationStack.spacing = 4

        // FULL BOTTOM ROW (location left | date right)
        let bottomRow = UIStackView(arrangedSubviews: [locationStack, dateLabel])
        bottomRow.axis = .horizontal
        bottomRow.distribution = .equalSpacing

        contentStack.addArrangedSubview(bottomRow)
        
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
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            contentStack.topAnchor.constraint(equalTo: slidexIndex.bottomAnchor, constant: 20),
            contentStack.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor, constant: 16),
            contentStack.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor, constant: -16),
            contentStack.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor, constant: -32),
            contentStack.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor),
            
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
