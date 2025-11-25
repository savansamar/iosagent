import UIKit
import SwiftUI

class ApartmentHorizontalView: UIView {
    
    var apartments: [ApartmentModel] = [] {
        didSet {
            collectionView.reloadData()
        }
    }
    
    var onApartmentSelected: ((ApartmentModel) -> Void)?
    
    // MARK: - UI Components
    
    private lazy var collectionView: UICollectionView = {
        let layout = createLayout()
        let cv = UICollectionView(frame: .zero, collectionViewLayout: layout)
        cv.translatesAutoresizingMaskIntoConstraints = false
        cv.backgroundColor = .clear
        cv.showsHorizontalScrollIndicator = false
        cv.contentInsetAdjustmentBehavior = .never
        cv.delegate = self
        cv.dataSource = self
        cv.register(ApartmentCell.self, forCellWithReuseIdentifier: ApartmentCell.reuseIdentifier)
        return cv
    }()
    
    // MARK: - Initialization
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupViews()
        setupConstraints()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupViews()
        setupConstraints()
    }
    
    // MARK: - Setup Methods
    
    private func setupViews() {
        backgroundColor = .clear
        addSubview(collectionView)
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            collectionView.leadingAnchor.constraint(equalTo: leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: trailingAnchor),
            collectionView.topAnchor.constraint(equalTo: topAnchor),
            collectionView.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
    }
    
    private func createLayout() -> UICollectionViewFlowLayout {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.minimumLineSpacing = 3
        layout.minimumInteritemSpacing = 0
        layout.sectionInset = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
        
        // Cell size
        let cellWidth: CGFloat = 200
        let cellHeight: CGFloat = 220
        layout.itemSize = CGSize(width: cellWidth, height: cellHeight)
        
        return layout
    }
    
 
    func reloadData() {
        collectionView.reloadData()
    }
    
    func scrollToTop() {
        collectionView.setContentOffset(.zero, animated: true)
    }
}

// MARK: - UICollectionViewDataSource

extension ApartmentHorizontalView: UICollectionViewDataSource {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return apartments.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: ApartmentCell.reuseIdentifier,
            for: indexPath
        ) as? ApartmentCell else {
            return UICollectionViewCell()
        }
        
        let apartment = apartments[indexPath.row]
        cell.configure(with: apartment)
        
        return cell
    }
}

// MARK: - UICollectionViewDelegate

extension ApartmentHorizontalView: UICollectionViewDelegate {
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let apartment = apartments[indexPath.row]
        onApartmentSelected?(apartment)
    }
}

// MARK: - UICollectionViewDelegateFlowLayout

extension ApartmentHorizontalView: UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
    }
}

// MARK: - Usage Example in Your Existing ViewController

/*
 
 // In your existing Apartment ViewController:
 
 class ApartmentViewController: UIViewController {
     
     private let apartmentHorizontalView: ApartmentHorizontalView = {
         let view = ApartmentHorizontalView()
         view.translatesAutoresizingMaskIntoConstraints = false
         return view
     }()
     
     override func viewDidLoad() {
         super.viewDidLoad()
         setupApartmentView()
     }
     
     private func setupApartmentView() {
         view.addSubview(apartmentHorizontalView)
         
         NSLayoutConstraint.activate([
             apartmentHorizontalView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
             apartmentHorizontalView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
             apartmentHorizontalView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
             apartmentHorizontalView.heightAnchor.constraint(equalToConstant: 280)
         ])
         
         // Load data
         apartmentHorizontalView.apartments = [
             ApartmentModel(name: "LUXURIOUS 3 BHK F..", price: "₹ 46,66,100", imageName: "land-one"),
             ApartmentModel(name: "Modern 2 BHK Apartment", price: "₹ 35,50,000", imageName: "land-one"),
             ApartmentModel(name: "Spacious 4 BHK Villa", price: "₹ 75,00,000", imageName: "land-one")
         ]
         
         // Handle selection
         apartmentHorizontalView.onApartmentSelected = { [weak self] apartment in
             print("Selected: \(apartment.name)")
             // Navigate to detail view
         }
     }
 }
 
 */

// MARK: - SwiftUI Preview

struct ApartmentHorizontalViewPreview: UIViewRepresentable {
    
    func makeUIView(context: Context) -> ApartmentHorizontalView {
        let view = ApartmentHorizontalView()
        view.apartments = [
            ApartmentModel(name: "LUXURIOUS 3 BHK F..", price: "₹ 46,66,100", imageName: "land-one"),
            ApartmentModel(name: "Modern 2 BHK Apartment", price: "₹ 35,50,000", imageName: "land-one"),
            ApartmentModel(name: "Spacious 4 BHK Villa", price: "₹ 75,00,000", imageName: "land-one"),
            ApartmentModel(name: "Cozy Studio Flat", price: "₹ 20,00,000", imageName: "land-one")
        ]
        return view
    }
    
    func updateUIView(_ uiView: ApartmentHorizontalView, context: Context) {}
}

struct ApartmentHorizontalViewPreviewProvider: PreviewProvider {
    static var previews: some View {
        ApartmentHorizontalViewPreview()
            .frame(height: 280)
            .padding()
    }
}
