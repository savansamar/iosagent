import UIKit
import SwiftUI

class DetailCell: UICollectionViewCell {

    let leftLabel = UILabel()
    let rightLabel = UILabel()
    private let container = UIStackView()

    override init(frame: CGRect) {
        super.init(frame: frame)

        container.axis = .horizontal
        container.distribution = .equalSpacing
        container.translatesAutoresizingMaskIntoConstraints = false
//        container.heightAnchor.constraint(equalToConstant: 94).isActive = true

        leftLabel.font = UIFont(name: "Poppins-Medium", size: 16)
        leftLabel.textColor = .black

        rightLabel.font = UIFont(name: "Poppins-Medium", size: 14)
        rightLabel.textColor = .systemGray2

        container.addArrangedSubview(leftLabel)
        container.addArrangedSubview(rightLabel)

        contentView.addSubview(container)

        NSLayoutConstraint.activate([
            container.topAnchor.constraint(equalTo: contentView.topAnchor),
            container.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            container.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            container.bottomAnchor.constraint(equalTo: contentView.bottomAnchor)
        ])
    }

    required init?(coder: NSCoder) { fatalError() }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        contentView.addBorder(sides: [.bottom], color: .lightGray, borderWidth: 0.5)
    }
}




struct DetailCellPreview: UIViewRepresentable {

    func makeUIView(context: Context) -> UIView {
        let cell = DetailCell(frame: CGRect(x: 0, y: 0,width: 300,height: 44))

        // Provide sample text for preview
        cell.leftLabel.text = "Bedrooms"
        cell.rightLabel.text = "3"

        return cell
    }

    func updateUIView(_ uiView: UIView, context: Context) {}
}

struct DetailCell_PreviewProvider: PreviewProvider {
    static var previews: some View {
        DetailCellPreview()
            .previewLayout(.sizeThatFits)
            .padding()
    }
}
