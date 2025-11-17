import UIKit

class ViewController: UIViewController {
    
    //create bearImageView Closure
    let bearImageView : UIImageView = {
        let logo = UIImage(named: "landing-one") // Create image
        let imageView = UIImageView(image: logo)
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()
    
    let descriptionTextView:UITextView = {
        let textView = UITextView()
//        textView.text = "Join us today in our fun and games!"
//        textView.font = UIFont.boldSystemFont(ofSize: 20)
//        textView.font = UIFont.preferredFont(forTextStyle: .subheadline)
        let attributedText = NSMutableAttributedString(string: "Join us today in our fun and games!",attributes: [NSAttributedString.Key.font: UIFont.boldSystemFont(ofSize: 18)])
        attributedText.append(NSMutableAttributedString(string: "\n\n\nAre you ready for loads and loads of fun? Don't wait any longer! We hope to see you in our stories soon.",attributes: [
            NSAttributedString.Key.font: UIFont.systemFont(ofSize: 13),
            NSAttributedString.Key.foregroundColor: UIColor.gray,
        ]))
        textView.attributedText = attributedText
        textView.layer.borderColor = UIColor.red.cgColor
        textView.layer.borderWidth = 0
        textView.layer.cornerRadius = 8
        textView.clipsToBounds = true
        textView.textAlignment = .center
        textView.isEditable = false
        textView.isScrollEnabled = false
        textView.translatesAutoresizingMaskIntoConstraints = false
        return textView
    }()
    
    let previousButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("PREV", for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 14)
        button.setTitleColor(.gray, for: .normal)
        return button
    }()
    
    let nextButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("NEXT", for: .normal)
        button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 14)
        
        button.setTitleColor(.mainPink, for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    private let pageControl: UIPageControl = {
        let pc = UIPageControl()
        pc.currentPage = 0
        pc.numberOfPages = 5
        pc.currentPageIndicatorTintColor = .mainPink
        pc.pageIndicatorTintColor = UIColor(red: 249/255, green: 207/255, blue: 244/255, alpha: 1)
        return pc
    }()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
    
        view.addSubview(bearImageView)
        view.addSubview(descriptionTextView)
        setupBottomControls()
        setupLayout()
    }
    
    fileprivate func setupBottomControls(){
//        view.addSubview(previousButton)
//        previousButton.backgroundColor = .red
//        previousButton.frame = CGRect(x:0,y:0,width: 800,height: 200)
//              
//        let greenView = UIView()
//        greenView.backgroundColor = .green
        
        
        let bottomControlsStackView = UIStackView(arrangedSubviews: [previousButton,pageControl,nextButton])
        bottomControlsStackView.translatesAutoresizingMaskIntoConstraints = false
        bottomControlsStackView.distribution = .fillEqually
//        bottomControlsStackView.axis = .vertical
        
        view.addSubview(bottomControlsStackView)
        
        NSLayoutConstraint.activate([
            bottomControlsStackView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            bottomControlsStackView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor),
            bottomControlsStackView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor),
            bottomControlsStackView.heightAnchor.constraint(equalToConstant: 50)
        ])
    }
    
    private func setupLayout() {
        let topImageContainerView = UIView()
        topImageContainerView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(topImageContainerView)
        
        topImageContainerView.topAnchor.constraint(equalTo: view.topAnchor).isActive = true
        topImageContainerView.leadingAnchor.constraint(equalTo: view.leadingAnchor).isActive = true
        topImageContainerView.trailingAnchor.constraint(equalTo: view.trailingAnchor).isActive = true
        topImageContainerView.heightAnchor.constraint(equalTo: view.heightAnchor,multiplier: 0.5).isActive = true
        
        topImageContainerView.addSubview(bearImageView)
        bearImageView.centerXAnchor.constraint(equalTo: topImageContainerView.centerXAnchor).isActive = true
        bearImageView.centerYAnchor.constraint(equalTo: topImageContainerView.centerYAnchor).isActive = true
        bearImageView.heightAnchor.constraint(equalTo:  topImageContainerView.heightAnchor,multiplier: 0.5).isActive = true
        
//        bearImageView.centerXAnchor.constraint(equalTo: view.centerXAnchor).isActive = true
////        bearImageView.centerYAnchor.constraint(equalTo: view.centerYAnchor).isActive = true
//        bearImageView.topAnchor.constraint(equalTo: view.topAnchor , constant: 100).isActive = true
//        bearImageView.widthAnchor.constraint(equalToConstant: 180).isActive = true
//        bearImageView.heightAnchor.constraint(equalToConstant: 180).isActive = true
        
        descriptionTextView.topAnchor.constraint(equalTo: topImageContainerView.bottomAnchor).isActive = true
        descriptionTextView.leftAnchor.constraint(equalTo: view.leftAnchor,constant: 24).isActive = true
        descriptionTextView.rightAnchor.constraint(equalTo: view.rightAnchor,constant: -24).isActive = true
//        descriptionTextView.leftAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leftAnchor).isActive = true
//        descriptionTextView.rightAnchor.constraint(equalTo: view.safeAreaLayoutGuide.rightAnchor).isActive = true
        // This stretch UITextView to the bottom of View, but text is still on top , beacuse this is like multiple line of TextField
        descriptionTextView.bottomAnchor.constraint(equalTo: view.bottomAnchor,constant: 0).isActive = true
    }
    
    
    

//    let titleLabel = UILabel()
//
//    // 1️⃣ Called only ONCE when view is first loaded into memory
//    override func viewDidLoad() {
//        super.viewDidLoad()
//        print("✅ viewDidLoad called")
//
//        // Setup background color and label
//        view.backgroundColor = .systemBlue
//        
//        titleLabel.text = "Welcome!"
//        titleLabel.textColor = .white
//        titleLabel.font = UIFont.boldSystemFont(ofSize: 24)
//        titleLabel.translatesAutoresizingMaskIntoConstraints = false
//        view.addSubview(titleLabel)
//
//        // Add constraints
//        NSLayoutConstraint.activate([
//            titleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
//            titleLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor)
//        ])
//    }
//
//    // 2️⃣ Called every time view is about to appear on screen
//    override func viewWillAppear(_ animated: Bool) {
//        super.viewWillAppear(animated)
//        print("🟡 viewWillAppear called")
//        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
//            print("⌛ 2 seconds passed!")
//            self.view.backgroundColor = .systemGreen
//            self.titleLabel.text = "Screen will appear"
//        }
//        
//    }
//
//    // 3️⃣ Called after view fully appears on screen
//    override func viewDidAppear(_ animated: Bool) {
//        super.viewDidAppear(animated)
//        print("🟢 viewDidAppear called")
//
//        // Simulate animation or data fetch
//        UIView.animate(withDuration: 3.0) {
//            self.view.backgroundColor = .systemGreen
//            self.titleLabel.text = "Screen did appear"
//        }
//    }
//
//    // 4️⃣ Called before view goes off screen
//    override func viewWillDisappear(_ animated: Bool) {
//        super.viewWillDisappear(animated)
//        print("🟠 viewWillDisappear called")
//        titleLabel.text = "Leaving screen..."
//    }
//
//    // 5️⃣ Called after view is no longer visible
//    override func viewDidDisappear(_ animated: Bool) {
//        super.viewDidDisappear(animated)
//        print("🔴 viewDidDisappear called")
//    }
}



extension UIColor {
    static var mainPink = UIColor(red: 232/255, green: 68/255, blue: 123/255, alpha: 1)
}
