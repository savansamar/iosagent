import UIKit

final class RadioView: UIView {
    
    // MARK: - Properties
    private let radio = RadioButton()
    
    var isSelectedDefault: Bool = false {
        didSet {
            radio.isSelected = isSelectedDefault
        }
    }
    
    var onSelectionChanged: ((Bool) -> Void)?
    
    // MARK: - UI Components
    private lazy var mainView: UIView = {
        let view = UIView()
        view.layer.cornerRadius = 8
        view.layer.borderWidth = 1
        view.layer.borderColor = UIColor.systemGray5.cgColor
        view.backgroundColor = .white
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private lazy var stackView: UIStackView = {
        let stack = UIStackView(arrangedSubviews: [radio, label])
        stack.axis = .horizontal
        stack.spacing = 8
        stack.alignment = .center
        stack.distribution = .fill
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()
    
    let label: UILabel = {
        let label = UILabel()
        label.text = "Mosque"
        label.font = UIFont(name: "Poppins-Medium", size: 14)
        label.textColor = .darkGray
        label.numberOfLines = 1
        label.setContentHuggingPriority(.required, for: .horizontal)
        label.setContentCompressionResistancePriority(.required, for: .horizontal)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    // MARK: - Initialization
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }
    
    // MARK: - Setup
    private func setupUI() {
        translatesAutoresizingMaskIntoConstraints = false
        
        addSubview(mainView)
        mainView.addSubview(stackView)
        
        setupGestures()
        setupConstraints()
    }
    
    private func setupGestures() {
        radio.addTarget(self, action: #selector(radioTapped), for: .touchUpInside)
        
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(radioTapped))
        mainView.isUserInteractionEnabled = true
        mainView.addGestureRecognizer(tapGesture)
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            // MainView hugs its content
            mainView.topAnchor.constraint(equalTo: topAnchor),
            mainView.leadingAnchor.constraint(equalTo: leadingAnchor),
            mainView.trailingAnchor.constraint(equalTo: trailingAnchor),
            mainView.bottomAnchor.constraint(equalTo: bottomAnchor),
            
            // Stack view with fixed padding
            stackView.topAnchor.constraint(equalTo: mainView.topAnchor, constant: 12),
            stackView.leadingAnchor.constraint(equalTo: mainView.leadingAnchor, constant: 16),
            stackView.trailingAnchor.constraint(equalTo: mainView.trailingAnchor, constant: -16),
            stackView.bottomAnchor.constraint(equalTo: mainView.bottomAnchor, constant: -12)
        ])
        
        // Let the view size itself based on content
        setContentHuggingPriority(.required, for: .horizontal)
        setContentCompressionResistancePriority(.required, for: .horizontal)
    }
    
    // MARK: - Layout
    override var intrinsicContentSize: CGSize {
        let stackSize = stackView.systemLayoutSizeFitting(UIView.layoutFittingCompressedSize)
        return CGSize(width: stackSize.width + 32, height: stackSize.height + 24)
    }
    
    // MARK: - Actions
    @objc private func radioTapped() {
        radio.isSelected.toggle()
        onSelectionChanged?(radio.isSelected)
    }
}

// MARK: - RadioButton
final class RadioButton: UIButton {
    
    private let outerCircle = CAShapeLayer()
    private let innerCircle = CAShapeLayer()
    
    override var isSelected: Bool {
        didSet {
            updateAppearance(animated: true)
        }
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupView()
    }
    
    private func setupView() {
        translatesAutoresizingMaskIntoConstraints = false
        backgroundColor = .clear
        
        NSLayoutConstraint.activate([
            widthAnchor.constraint(equalToConstant: 20),
            heightAnchor.constraint(equalToConstant: 20)
        ])
        
        // Setup outer circle layer
        outerCircle.fillColor = UIColor.clear.cgColor
        outerCircle.strokeColor = UIColor.systemGray4.cgColor
        outerCircle.lineWidth = 2
        layer.addSublayer(outerCircle)
        
        // Setup inner circle layer
        innerCircle.fillColor = UIColor.clear.cgColor
        layer.addSublayer(innerCircle)
        
        updateAppearance(animated: false)
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        
        // Draw perfect circles using bounds
        let center = CGPoint(x: bounds.midX, y: bounds.midY)
        let outerRadius = min(bounds.width, bounds.height) / 2 - 1
        let innerRadius = outerRadius * 0.5
        
        // Outer circle path
        let outerPath = UIBezierPath(
            arcCenter: center,
            radius: outerRadius,
            startAngle: 0,
            endAngle: .pi * 2,
            clockwise: true
        )
        outerCircle.path = outerPath.cgPath
        
        // Inner circle path
        let innerPath = UIBezierPath(
            arcCenter: center,
            radius: innerRadius,
            startAngle: 0,
            endAngle: .pi * 2,
            clockwise: true
        )
        innerCircle.path = innerPath.cgPath
    }
    
    private func updateAppearance(animated: Bool) {
        let changes = {
            if self.isSelected {
                self.outerCircle.strokeColor = UIColor.systemGreen.cgColor
                self.innerCircle.fillColor = UIColor.systemGreen.cgColor
                self.innerCircle.transform = CATransform3DIdentity
            } else {
                self.outerCircle.strokeColor = UIColor.systemGray4.cgColor
                self.innerCircle.fillColor = UIColor.clear.cgColor
                self.innerCircle.transform = CATransform3DMakeScale(0.01, 0.01, 1)
            }
        }
        
        if animated {
            CATransaction.begin()
            CATransaction.setAnimationDuration(0.2)
            CATransaction.setAnimationTimingFunction(CAMediaTimingFunction(name: .easeInEaseOut))
            changes()
            CATransaction.commit()
        } else {
            CATransaction.begin()
            CATransaction.setDisableActions(true)
            changes()
            CATransaction.commit()
        }
    }
    
}
