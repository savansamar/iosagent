//
//  DetailsVC.swift
//  uikit
//
//  Created by MACM72 on 24/11/25.
//

import UIKit
import SwiftUI


class DetailView: UIView, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    
    
    var items: [DetailItem] = [] {          // ← your model array
        didSet {
            collectionView.reloadData()
        }
    }

    private lazy var collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        layout.minimumLineSpacing = 10
        layout.itemSize = CGSize(width: UIScreen.main.bounds.width - 40, height: DetailItem.rowHeight)

        let cv = UICollectionView(frame: .zero, collectionViewLayout: layout)
        cv.backgroundColor = .clear
        cv.translatesAutoresizingMaskIntoConstraints = false
        cv.isScrollEnabled = false
        cv.dataSource = self
        cv.delegate = self
        cv.register(DetailCell.self, forCellWithReuseIdentifier: "DetailCell")
        return cv
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }

    required init?(coder: NSCoder) {
        fatalError()
    }

    private func setupUI() {
        addSubview(collectionView)

        NSLayoutConstraint.activate([
            collectionView.topAnchor.constraint(equalTo: topAnchor),
            collectionView.leadingAnchor.constraint(equalTo: leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: trailingAnchor),
            collectionView.bottomAnchor.constraint(equalTo: bottomAnchor),
//            collectionView.heightAnchor.constraint(equalToConstant: CGFloat(detailsData.count) * 50)
        ])
    }

    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        items.count
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "DetailCell", for: indexPath) as! DetailCell
        let item = items[indexPath.item]
        cell.leftLabel.text = item.title
        cell.rightLabel.text = item.value
        return cell
    }
}


// MARK: - SwiftUI Preview
struct DetailView_Preview: UIViewRepresentable {

    func makeUIView(context: Context) -> UIView {
        return DetailView()
    }

    func updateUIView(_ uiView: UIView, context: Context) {
        // Nothing to update
    }
}

struct DetailsVC_PreviewProvider_Previews: PreviewProvider {
    static var previews: some View {
        DetailView_Preview()
            .previewDevice("iPhone 15")
            .ignoresSafeArea()
    }
}
