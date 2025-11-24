//
//  CustomButton.swift
//  uikit
//
//  Created by MACM72 on 18/11/25.
//

import UIKit

class CustomButton: UIButton {

    var onTap: (() -> Void)?
  
    var label: UILabel = {
        let label = UILabel()
        label.text = "Register"
        label.font = UIFont(name: "Poppins-SemiBold", size: 15)
        label.textColor = .white
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setUp()
        setConstraints()
        
        addTarget(self, action: #selector(buttonTapped), for: .touchUpInside)
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setUp()
        setConstraints()
        
        addTarget(self, action: #selector(buttonTapped), for: .touchUpInside)
        // This initializer is called when the view is loaded from Storyboard or XIB.
        // Storyboards/XIBs use NSCoder to decode the view’s archived layout and properties.
        // 'required' ensures all subclasses implement this initializer (because UIView adopts NSCoding).
        // We call setup() here too so the UI looks the same whether created in Storyboard or in code.
    }
    
    private func setUp(){
        backgroundColor = .systemGreen
        layer.cornerRadius = 20
        clipsToBounds = true
        translatesAutoresizingMaskIntoConstraints = false
        
        addSubview(label)
    }
    
    private func setConstraints() {
        NSLayoutConstraint.activate([
            label.centerXAnchor.constraint(equalTo: centerXAnchor),
            label.centerYAnchor.constraint(equalTo: centerYAnchor)
        ])
    }
    
    @objc private func buttonTapped() {
        UIView.animate(withDuration: 0.1, animations: {
            self.transform = CGAffineTransform(scaleX: 0.8, y: 0.8)
        }) { _ in
            UIView.animate(withDuration: 0.1) {
                self.transform = CGAffineTransform.identity
            }
        }
          onTap?()  // triggers the closure
    }
}
