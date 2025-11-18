import UIKit

class InputField: UIView {

    var onTextChange: ((String) -> Void)?
    var onRightIconTapped: (() -> Void)?

    private let wrapperView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .white
        view.layer.cornerRadius = 6
        view.layer.borderWidth = 0.8
        view.layer.borderColor = UIColor.systemGray5.cgColor
        view.layer.masksToBounds = true
        return view
    }()

    let textField: UITextField = {
        let tf = UITextField()
        tf.translatesAutoresizingMaskIntoConstraints = false
        tf.autocapitalizationType = .none
        tf.autocorrectionType = .no
        tf.backgroundColor = .clear
        tf.borderStyle = .none
        tf.font = UIFont(name: "Poppins-Medium", size: 14)
        tf.textColor = .darkGray
        tf.attributedPlaceholder = NSAttributedString(
            string: "Enter text",
            attributes: [.foregroundColor: UIColor.darkGray, .font: UIFont(name: "Poppins-Medium", size: 13)]
        )
        return tf
    }()

    private let rightButton: UIButton = {
        let btn = UIButton(type: .system)
        btn.translatesAutoresizingMaskIntoConstraints = false
        btn.tintColor = .gray
        btn.isHidden = true
        btn.adjustsImageWhenHighlighted = true
        return btn
    }()

    private var textTrailingConstraint: NSLayoutConstraint!
    private var isSecureField: Bool = false
    private var rightIcon: UIImage?

    // MARK: - Initializer
    init(isSecureField: Bool = false, rightIcon: UIImage? = nil) {
        super.init(frame: .zero)

        self.isSecureField = isSecureField
        self.rightIcon = rightIcon

        textField.isSecureTextEntry = isSecureField

        // Priority: isSecureField > rightIcon
        if isSecureField {
            rightButton.setImage(UIImage(systemName: "eye.fill"), for: .normal)
            rightButton.isHidden = false
        } else if let icon = rightIcon {
            rightButton.setImage(icon, for: .normal)
            rightButton.isHidden = false
        }

        setup()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setup()
    }

    private func setup() {
        addSubview(wrapperView)
        wrapperView.addSubview(textField)
        wrapperView.addSubview(rightButton)

        rightButton.addTarget(self, action: #selector(rightButtonTapped), for: .touchUpInside)

        // Wrapper constraints
        NSLayoutConstraint.activate([
            wrapperView.leadingAnchor.constraint(equalTo: leadingAnchor),
            wrapperView.trailingAnchor.constraint(equalTo: trailingAnchor),
            wrapperView.topAnchor.constraint(equalTo: topAnchor),
            wrapperView.bottomAnchor.constraint(equalTo: bottomAnchor),

            rightButton.trailingAnchor.constraint(equalTo: wrapperView.trailingAnchor, constant: -12),
            rightButton.centerYAnchor.constraint(equalTo: wrapperView.centerYAnchor),
            rightButton.widthAnchor.constraint(equalToConstant: 20),
            rightButton.heightAnchor.constraint(equalToConstant: 20)
        ])

        // TextField constraints
        // Dynamically set trailing based on button visibility
        let trailingAnchor = rightButton.isHidden ? wrapperView.trailingAnchor : rightButton.leadingAnchor
        let trailingConstant: CGFloat = rightButton.isHidden ? -12 : -8
        
        textTrailingConstraint = textField.trailingAnchor.constraint(equalTo: trailingAnchor, constant: trailingConstant)

        NSLayoutConstraint.activate([
            textField.leadingAnchor.constraint(equalTo: wrapperView.leadingAnchor, constant: 12),
            textTrailingConstraint,
            textField.topAnchor.constraint(equalTo: wrapperView.topAnchor, constant: 8),
            textField.bottomAnchor.constraint(equalTo: wrapperView.bottomAnchor, constant: -8)
        ])

        textField.addTarget(self, action: #selector(textDidChange(_:)), for: .editingChanged)
    }
 
    @objc private func textDidChange(_ sender: UITextField) {
        onTextChange?(sender.text ?? "")
    }

    @objc private func rightButtonTapped() {
        
        UIView.animate(withDuration: 0.1, animations: {
            self.rightButton.transform = CGAffineTransform(scaleX: 0.8, y: 0.8)
        }) { _ in
            UIView.animate(withDuration: 0.1) {
                self.rightButton.transform = CGAffineTransform.identity
            }
        }
        
        if isSecureField {
            // Toggle secure entry for password fields
            textField.isSecureTextEntry.toggle()
            let iconName = textField.isSecureTextEntry ? "eye.fill" : "eye.slash.fill"
            rightButton.setImage(UIImage(systemName: iconName), for: .normal)
        } else {
            // Call custom callback for non-secure fields with custom icon
            onRightIconTapped?()
        }
    }
}

// MARK: - Usage Examples
/*
// Example 1: Password field (isSecureField takes priority)
let passwordField = InputField(isSecureField: true)

// Example 2: Regular field with custom right icon
let searchField = InputField(rightIcon: UIImage(systemName: "magnifyingglass"))
searchField.onRightIconTapped = {
    print("Search icon tapped")
}

// Example 3: Regular field without any icon
let plainField = InputField()

// Example 4: Even if you pass both, isSecureField takes priority
let secureWithIcon = InputField(isSecureField: true, rightIcon: UIImage(systemName: "star"))
// Will show eye icon, not star icon
*/
