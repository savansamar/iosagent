import UIKit


class LanguageDropdownButton: UIButton {
    
    var dropView = DropDownView()
    var isOpen = false
    var heightConstraint = NSLayoutConstraint()
    
    // UI Components
    private let customTitleLabel: UILabel = {
        let label = UILabel()
        label.textColor = .black
        label.font = UIFont(name: "Poppins-SemiBold", size: 13)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let arrowImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.tintColor = .black
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.image = UIImage(systemName: "chevron.down")
        return imageView
    }()
    
    // Public property to set title from parent
    var dropdownTitle: String = "Eng" {
        didSet {
            customTitleLabel.text = dropdownTitle
        }
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupUI() {
        self.backgroundColor = UIColor(red: 255/255, green: 222/255, blue: 89/255, alpha: 1)
        
        self.layer.borderWidth = 0
        self.layer.borderColor = UIColor.red.cgColor
   
        
        // Setup dropdown
        dropView = DropDownView()
        dropView.translatesAutoresizingMaskIntoConstraints = false
        dropView.alpha = 0 // Start hidden
        dropView.updateData(["Spa", "ENG(US)","Hin"])
        
        setCornerRadius()
        // Add subviews
        addSubview(customTitleLabel)
        addSubview(arrowImageView)
        
        // Setup constraints
        NSLayoutConstraint.activate([
            customTitleLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 8),
            customTitleLabel.centerYAnchor.constraint(equalTo: centerYAnchor),
            customTitleLabel.trailingAnchor.constraint(equalTo: arrowImageView.leadingAnchor, constant: -2),
            
            arrowImageView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -4),
            arrowImageView.centerYAnchor.constraint(equalTo: centerYAnchor),
            arrowImageView.widthAnchor.constraint(equalToConstant: 16),
            arrowImageView.heightAnchor.constraint(equalToConstant: 16)
        ])
        
        customTitleLabel.text = dropdownTitle
    }
    
    override func didMoveToSuperview() {
        super.didMoveToSuperview()
        
        guard let superview = self.superview else { return }
        
        // 🔑 KEY: Insert dropdown BELOW the button so it appears behind
        superview.insertSubview(dropView, belowSubview: self)
        
        // Position dropdown right below the button
        NSLayoutConstraint.activate([
            dropView.topAnchor.constraint(equalTo: self.bottomAnchor, constant: -8), // Slight overlap for seamless look
            dropView.leadingAnchor.constraint(equalTo: self.leadingAnchor),
            dropView.trailingAnchor.constraint(equalTo: self.trailingAnchor)
        ])
        
        // Height starts at 0
        heightConstraint = dropView.heightAnchor.constraint(equalToConstant: 0)
        heightConstraint.isActive = true
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        print("Finger touched the view \(isOpen)")
        toggleDropdown()
    }
    
    private func setCornerRadius() {
        self.layer.cornerRadius = 14
        
        if isOpen == true {
            self.layer.maskedCorners = [
                .layerMinXMinYCorner,
                .layerMaxXMinYCorner
            ]

        } else {
            self.layer.maskedCorners = [
                .layerMinXMinYCorner,
                .layerMaxXMinYCorner,
                .layerMinXMaxYCorner,
                .layerMaxXMaxYCorner
            ]
        }
    }
    
    private func toggleDropdown() {
        isOpen.toggle()
        setCornerRadius()
        
        let targetHeight: CGFloat = isOpen ? 150 : 0
        let targetAlpha: CGFloat = isOpen ? 1.0 : 0.0
     
        
        
        if dropView.tableView.contentSize.height > 150 {
            heightConstraint.constant = 150
        } else{
            heightConstraint.constant = targetHeight
        }
        
        
        // Bring dropdown to front when opening, send to back when closing
        if isOpen {
            self.superview?.bringSubviewToFront(dropView)
            self.superview?.bringSubviewToFront(self)
        }
        
        // Smooth animation
        UIView.animate(withDuration: 0.3, delay: 0, options: .curveEaseInOut, animations: {
            // Animate height change
            self.superview?.layoutIfNeeded()
            
            // Fade in/out
            self.dropView.alpha = targetAlpha
            
            // Rotate arrow
            self.arrowImageView.transform = self.isOpen ? CGAffineTransform(rotationAngle: .pi) : .identity
        }, completion: { _ in
            // Send to back when closed
            if !self.isOpen {
                self.superview?.sendSubviewToBack(self.dropView)
            }
        })
    }
    
    func setTitle(_ title: String) {
        self.dropdownTitle = title
    }
    
    func updateDropdownOptions(_ options: [String]) {
        dropView.updateData(options)
    }
}


class DropDownView: UIView, UITableViewDelegate, UITableViewDataSource {
    
    var dropDownOptions: [String] = []
    var tableView = UITableView()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupTableView()
    }
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupTableView() {
        tableView.dataSource = self
        tableView.delegate = self
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        
        // Styling
        tableView.backgroundColor = UIColor(red: 255/255, green: 222/255, blue: 89/255, alpha: 1)
        tableView.layer.borderColor = UIColor.green.cgColor
        tableView.layer.borderWidth = 0
        tableView.layer.cornerRadius = 14
        tableView.layer.maskedCorners = [.layerMinXMaxYCorner, .layerMaxXMaxYCorner]
        
        tableView.layoutMargins = .zero
        tableView.separatorInset = .zero
        tableView.directionalLayoutMargins = .zero
//        tableView.separatorStyle = .singleLine
        tableView.rowHeight = 44
        
        // Container styling with shadow
        self.backgroundColor = .clear
        self.layer.shadowColor = UIColor.black.cgColor
        self.layer.shadowOpacity = 0.15
        self.layer.shadowOffset = CGSize(width: 0, height: 4)
        self.layer.shadowRadius = 8
        self.clipsToBounds = false
        
        self.addSubview(tableView)
        
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: self.topAnchor, constant: 8), // Padding from button
            tableView.bottomAnchor.constraint(equalTo: self.bottomAnchor),
            tableView.leadingAnchor.constraint(equalTo: self.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: self.trailingAnchor)
        ])
    }
    
    // MARK: - UITableView DataSource
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return dropDownOptions.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)

        cell.separatorInset = .zero
        cell.layoutMargins = .zero
        cell.preservesSuperviewLayoutMargins = false

        // Use textLabel (not contentConfiguration)
        cell.textLabel?.text = dropDownOptions[indexPath.row]
        cell.textLabel?.textAlignment = .center
        cell.textLabel?.font = UIFont(name: "Poppins-Medium", size: 12)
        cell.textLabel?.textColor = .black

        cell.backgroundColor = UIColor(
            red: 255/255,
            green: 222/255,
            blue: 89/255,
            alpha: 1
        )

        return cell
    }
    
    // MARK: - UITableView Delegate
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        print("Selected: \(dropDownOptions[indexPath.row])")
        tableView.deselectRow(at: indexPath, animated: true)
    }
    
    // MARK: - Public Methods
    
    func updateData(_ items: [String]) {
        self.dropDownOptions = items
        tableView.reloadData()
    }
}


