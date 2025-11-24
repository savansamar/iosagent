//
//  Header.swift
//  uikit
//
//  Created by MACM72 on 24/11/25.
//

import Foundation
import UIKit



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

