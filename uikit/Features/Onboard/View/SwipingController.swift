import UIKit

class SwipingController: UICollectionViewController, UICollectionViewDelegateFlowLayout {

    let pages = [
        Page(
            imageName: "landing-one",
            headerText: "Join us today in our fun and games!",
            bodyText: "Are you ready for loads and loads of fun? Don't wait any longer! We hope to see you in our stories soon."
        ),
        Page(
            imageName: "landing-two",
            headerText: "Subscribe and get coupons on our daily events",
            bodyText: "Become a subscriber today and enjoy exclusive discounts, event coupons, and early access to our latest offers every day."
        ),
        Page(
            imageName: "landing-three",
            headerText: "VIP members special services",
            bodyText: "Unlock premium features, personalized support, and priority access to upcoming events when you join our VIP membership."
        )
    ]

    // MARK: Buttons + PageControl

    let previousButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("PREV", for: .normal)
        button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 14)
        button.setTitleColor(.gray, for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.addTarget(self, action: #selector(handleBack), for: .touchUpInside)
        return button
    }()

    let nextButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("NEXT", for: .normal)
        button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 14)
        button.setTitleColor(.mainPink, for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.addTarget(self, action: #selector(handleNext), for: .touchUpInside)
        return button
    }()

    private lazy var pageControl: UIPageControl = {
        let pc = UIPageControl()
        pc.numberOfPages = pages.count
        pc.currentPage = 0
        pc.currentPageIndicatorTintColor = .mainPink
        pc.pageIndicatorTintColor = UIColor(red: 249/255, green: 207/255, blue: 244/255, alpha: 1)
        return pc
    }()

    // MARK: - NEXT / BACK
    @objc private func handleNext() {
        let nextIndex = pageControl.currentPage + 1

        // Last page → go to Auth Screen
        if nextIndex >= pages.count {
            let authVC = AuthController()
            navigationController?.pushViewController(authVC, animated: true)
            return
        }

        pageControl.currentPage = nextIndex

        let x = CGFloat(nextIndex) * view.bounds.width
        collectionView.setContentOffset(CGPoint(x: x, y: 0), animated: true)
    }

    @objc private func handleBack() {
        let prevIndex = max(pageControl.currentPage - 1, 0)
        pageControl.currentPage = prevIndex

        let x = CGFloat(prevIndex) * view.bounds.width
        collectionView.setContentOffset(CGPoint(x: x, y: 0), animated: true)
    }

    // MARK: - Layout Fix (Important for NavigationController)
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()

        collectionView.frame = view.bounds

        // Ensure correct size after layout changes
        if let flow = collectionViewLayout as? UICollectionViewFlowLayout {
            if flow.itemSize != view.bounds.size {
                flow.itemSize = view.bounds.size
                flow.invalidateLayout()
            }
        }
    }

    // MARK: - Setup
    override func viewDidLoad() {
        super.viewDidLoad()

        setupBottomControls()

        collectionView.backgroundColor = .white
        collectionView.register(PageCell.self, forCellWithReuseIdentifier: "cellID")
        collectionView.isPagingEnabled = true
        collectionView.showsHorizontalScrollIndicator = false

        if let flow = collectionViewLayout as? UICollectionViewFlowLayout {
            flow.scrollDirection = .horizontal
            flow.minimumLineSpacing = 0
            flow.itemSize = view.bounds.size
        }
    }

    // Keep page in center after rotation
    override func viewWillTransition(to size: CGSize, with coordinator: UIViewControllerTransitionCoordinator) {
        coordinator.animate(alongsideTransition: { _ in
            self.collectionViewLayout.invalidateLayout()

            let index = self.pageControl.currentPage
            let x = CGFloat(index) * size.width

            self.collectionView.setContentOffset(CGPoint(x: x, y: 0), animated: false)
        })
    }

    // MARK: - Scroll sync
    override func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
        let page = Int(scrollView.contentOffset.x / view.bounds.width)
        pageControl.currentPage = page
    }

    // MARK: - Bottom Controls UI
    private func setupBottomControls() {
        let stack = UIStackView(arrangedSubviews: [previousButton, pageControl, nextButton])
        stack.translatesAutoresizingMaskIntoConstraints = false
        stack.distribution = .fillEqually

        view.addSubview(stack)

        NSLayoutConstraint.activate([
            stack.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            stack.heightAnchor.constraint(equalToConstant: 50)
        ])
    }

    // MARK: UICollectionView Data Source
    override func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        pages.count
    }

    override func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {

        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cellID", for: indexPath) as! PageCell
        cell.page = pages[indexPath.item]
        return cell
    }

    // Required by FlowLayout
    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {
        return view.bounds.size
    }
}
