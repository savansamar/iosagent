//
//  ImageSliderCell.swift
//  uikit
//
//  Created by MACM72 on 19/11/25.
//

import Foundation
import UIKit
import SwiftUI

final class ImageSliderCell: UICollectionViewCell {
    static let reuseId = "ImageSliderCell"

    private let imageView: UIImageView = {
        let img = UIImageView()
        img.contentMode = .scaleAspectFill
        img.clipsToBounds = true
        img.translatesAutoresizingMaskIntoConstraints = false
        return img
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)

        contentView.addSubview(imageView)
        NSLayoutConstraint.activate([
            imageView.topAnchor.constraint(equalTo: contentView.topAnchor),
            imageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            imageView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            imageView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor)
        ])
    }

    required init?(coder: NSCoder) { fatalError() }

    override func prepareForReuse() {
        super.prepareForReuse()
        imageView.image = nil
    }

    func configure(_ item: ImageItem) {
        imageView.image = UIImage(named: item.name)
    }
}



struct ImageSliderCellPreview: PreviewProvider {
    static var previews: some View {
        ImageSliderCellWrapper()
            .frame(height: 250)
            .previewLayout(.sizeThatFits)
    }
}

struct ImageSliderCellWrapper: UIViewRepresentable {
    func makeUIView(context: Context) -> UIView {
        let cell = ImageSliderCell()
        cell.configure(ImageItem(name: "land-one"))
        return cell.contentView
    }

    func updateUIView(_ uiView: UIView, context: Context) {}
}
