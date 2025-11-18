import UIKit


enum SelectionType {
        case mosque
        case university
        case none
}


class AuthController: UIViewController {

    private let scrollView = UIScrollView()
    private let contentStack = UIStackView()
    private let descriptionStack = UIStackView()
    private let genralRowStack = UIStackView()
    private let mosqueView = RadioView()
    private let universityView = RadioView()
    private var languageDropdown = LanguageDropdownButton()
    private var selectedType: SelectionType = .none
    private let registerBtn = CustomButton()
    let resgisterContainer = UIView()

    // InputFields directly
    private let label = InputField()
    private let address = InputField(rightIcon: UIImage(systemName: "mappin.circle.fill"))
    private let firstName = InputField()
    private let lastName = InputField()
    private let emailField = InputField()
    private let passwordField = InputField(isSecureField: true)
    private let cpasswordField = InputField(isSecureField: true)
    private let mobilePasswordField = InputField(isSecureField: true)

    private let signupLabel: UILabel = {
        let label = UILabel()
        label.text = "Signup"
        label.font = UIFont(name: "Poppins-Bold", size: 32)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let loginDesc: UILabel = {
        let label = UILabel()
        label.text = "Already hava an account? "
        label.font = UIFont(name: "Poppins-Regular", size: 12)
        label.textColor = .darkGray
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let loginButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Login", for: .normal)
        button.titleLabel?.font = UIFont(name: "Poppins-Medium", size: 13)
        button.setTitleColor(.darkGray, for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()

    private let languageButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("ENG", for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.titleLabel?.font = .systemFont(ofSize: 14, weight: .bold)
        button.backgroundColor = UIColor(red: 255/255, green: 222/255, blue: 89/255, alpha: 1)
        button.layer.cornerRadius = 15
        return button
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        setupUI()
        addFields()
        setupConstraints()
        
        mosqueView.isSelectedDefault = selectedType == .mosque
        mosqueView.label.text = "Mosques"
        mosqueView.onSelectionChanged = { isSelected in
            self.updateSelection(.mosque)
        }
        
        universityView.isSelectedDefault = selectedType == .university
        universityView.label.text = "Colleage/University"
        
        universityView.onSelectionChanged = { isSelected in
            self.updateSelection(.university)
        }
        
        registerBtn.onTap = {
            print("registerBtn")
        }
        
        
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(handleTapOutside))
           tapGesture.cancelsTouchesInView = false
           view.addGestureRecognizer(tapGesture)
    }

    @objc private func handleTapOutside() {
        view.endEditing(true)  // hides keyboard
    }
    
    // MARK: - Setup UI
    private func setupUI() {
        view.addSubview(signupLabel)
        view.addSubview(descriptionStack)
        view.addSubview(languageDropdown)
        view.addSubview(scrollView)
        scrollView.addSubview(contentStack)
        
        descriptionStack.translatesAutoresizingMaskIntoConstraints = false
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentStack.translatesAutoresizingMaskIntoConstraints = false
        languageDropdown.translatesAutoresizingMaskIntoConstraints = false
        mosqueView.translatesAutoresizingMaskIntoConstraints = false
        universityView.translatesAutoresizingMaskIntoConstraints = false

//        radio.setContentHuggingPriority(.required, for: .horizontal)
//        radio.setContentCompressionResistancePriority(.required, for: .horizontal)

        contentStack.axis = .vertical
        contentStack.spacing = 16
//        contentStack.alignment = .center
        
        descriptionStack.axis = .horizontal
        descriptionStack.distribution = .fillProportionally
        descriptionStack.spacing = 0
        descriptionStack.alignment = .center
        
        genralRowStack.axis = .horizontal
        genralRowStack.distribution  = .fillEqually
        genralRowStack.spacing = 4
        genralRowStack.alignment = .center
             
        genralRowStack.addArrangedSubview(mosqueView)
        genralRowStack.addArrangedSubview(universityView)
        descriptionStack.addArrangedSubview(loginDesc)
        descriptionStack.addArrangedSubview(loginButton)
    }

    // MARK: - Add fields
    private func addFields() {
        label.textField.placeholder = "Enter name of mosuque"
        address.textField.placeholder = "Address of place"
        firstName.textField.placeholder = "Enter your first name"
        lastName.textField.placeholder = "Enter your last name"
        emailField.textField.placeholder = "Enter your email"
        passwordField.textField.placeholder = "Enter password"
        cpasswordField.textField.placeholder = "Enter confirm password"
        mobilePasswordField.textField.placeholder = "Enter mobile password"
        address.textField.isUserInteractionEnabled = false
        
        address.onRightIconTapped = {
            print("Search icon tapped")
            self.address.textField.text = "New York"
        }
        
        
        let topSpacer = UIView()
        topSpacer.translatesAutoresizingMaskIntoConstraints = false
        topSpacer.heightAnchor.constraint(equalToConstant: 8).isActive = true
        
        let bottomSpacer = UIView()
        bottomSpacer.translatesAutoresizingMaskIntoConstraints = false
        bottomSpacer.heightAnchor.constraint(equalToConstant: 3).isActive = true
        
        let spacer = UIView()
        spacer.translatesAutoresizingMaskIntoConstraints = false
        spacer.heightAnchor.constraint(equalToConstant: 30).isActive = true
         
        // Add InputFields directly into stack
        contentStack.addArrangedSubview(topSpacer)
        contentStack.addArrangedSubview(genralRowStack)
        contentStack.addArrangedSubview(bottomSpacer)
        contentStack.addArrangedSubview(label)
        contentStack.addArrangedSubview(address)
        contentStack.addArrangedSubview(firstName)
        contentStack.addArrangedSubview(lastName)
        contentStack.addArrangedSubview(emailField)
        contentStack.addArrangedSubview(passwordField)
        contentStack.addArrangedSubview(cpasswordField)
        contentStack.addArrangedSubview(mobilePasswordField)
        contentStack.addArrangedSubview(spacer)
        contentStack.addArrangedSubview(resgisterContainer)
        
        resgisterContainer.translatesAutoresizingMaskIntoConstraints = false
        resgisterContainer.widthAnchor.constraint(equalToConstant: 120).isActive = true
       
        resgisterContainer.addSubview(registerBtn)
    }

    // MARK: - Constraints
    private func setupConstraints() {
        
        NSLayoutConstraint.activate([
            signupLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            signupLabel.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 24),
            
            descriptionStack.topAnchor.constraint(equalTo: signupLabel.bottomAnchor, constant: 0),
            descriptionStack.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor,constant: 24),
            descriptionStack.trailingAnchor.constraint(lessThanOrEqualTo: view.trailingAnchor, constant: -24),
            
            languageDropdown.centerYAnchor.constraint(equalTo: signupLabel.centerYAnchor),
            languageDropdown.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -24),
            languageDropdown.widthAnchor.constraint(equalToConstant: 70),
            languageDropdown.heightAnchor.constraint(equalToConstant: 30),

            scrollView.topAnchor.constraint(equalTo: descriptionStack.bottomAnchor, constant: 10),
            scrollView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
                 
            contentStack.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
            contentStack.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor, constant: 20),
            contentStack.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor, constant: -20),
            contentStack.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor),
            contentStack.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor, constant: -40),
            
            
            registerBtn.centerXAnchor.constraint(equalTo: resgisterContainer.centerXAnchor),
            registerBtn.topAnchor.constraint(equalTo: resgisterContainer.topAnchor),
            registerBtn.bottomAnchor.constraint(equalTo: resgisterContainer.bottomAnchor),
            registerBtn.widthAnchor.constraint(equalToConstant: 120),
            registerBtn.heightAnchor.constraint(equalToConstant: 40),
            
            mosqueView.heightAnchor.constraint(equalToConstant: 40),
            universityView.heightAnchor.constraint(equalToConstant: 40),
            
            label.heightAnchor.constraint(equalToConstant: 42),
            firstName.heightAnchor.constraint(equalToConstant: 42),
            lastName.heightAnchor.constraint(equalToConstant: 42),
            emailField.heightAnchor.constraint(equalToConstant: 42),
            passwordField.heightAnchor.constraint(equalToConstant: 42),
            cpasswordField.heightAnchor.constraint(equalToConstant: 42),
            mobilePasswordField.heightAnchor.constraint(equalToConstant: 42)
        ])
    }
    
    private func updateSelection(_ type: SelectionType) {
          selectedType = type
        mosqueView.isSelectedDefault = (type == .mosque)
          universityView.isSelectedDefault = (type == .university)
          print("Selected type is now: \(selectedType)")
      }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        print("Finger touched the view ")
        
    }
}
