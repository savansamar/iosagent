import UIKit
import SwiftUI

final class ImageSliderViewController: UIViewController {

    private let items: [ImageItem]
    var onSlideChanged: ((Int) -> Void)?

    // MARK: lazy → created only when accessed (saves memory)
    private lazy var collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.minimumLineSpacing = 0
        layout.minimumInteritemSpacing = 0

        let cv = UICollectionView(frame: .zero, collectionViewLayout: layout)
        cv.translatesAutoresizingMaskIntoConstraints = false
        cv.showsHorizontalScrollIndicator = false
        cv.isPagingEnabled = true
        cv.contentInset = .zero
        cv.register(ImageSliderCell.self, forCellWithReuseIdentifier: ImageSliderCell.reuseId)
        cv.dataSource = self
        cv.delegate = self
        return cv
    }()

    init(items: [ImageItem]) {
        self.items = items
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.addSubview(collectionView)

        NSLayoutConstraint.activate([
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            collectionView.topAnchor.constraint(equalTo: view.topAnchor),
            collectionView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    override func viewWillTransition(to size: CGSize, with coordinator: UIViewControllerTransitionCoordinator) {
        super.viewWillTransition(to: size, with: coordinator)
        coordinator.animate(alongsideTransition: { _ in
            self.collectionView.collectionViewLayout.invalidateLayout()
        })
    }

}


extension ImageSliderViewController: UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        items.count
    }


    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: ImageSliderCell.reuseId, for: indexPath) as! ImageSliderCell
        cell.configure(items[indexPath.item])
        return cell
    }


    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: collectionView.frame.width, height: collectionView.frame.height)
    }

    
    func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
            // Calculate the current page
            let pageWidth = scrollView.frame.width
            let currentIndex = Int(scrollView.contentOffset.x / pageWidth)
            print("Current Active Index: \(currentIndex)")
            
            // Call a callback if needed
            onSlideChanged?(currentIndex)
    }
}



struct ImageSliderPreview: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> UIViewController {
        
        let items = [
            ImageItem(name: "land-one"),
            ImageItem(name: "land-two"),
            ImageItem(name: "land-three")
        ]
        
        return ImageSliderViewController(items: items)
    }


    func updateUIViewController(_ uiViewController: UIViewController, context: Context) {}
}


struct ImageSliderPreview_Previews: PreviewProvider {
    static var previews: some View {
        ImageSliderPreview()
        .frame(height: 260)
        .previewLayout(.sizeThatFits)
    }
}
