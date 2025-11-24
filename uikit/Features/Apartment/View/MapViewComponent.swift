import UIKit
import MapKit

class MapViewComponent: UIView {

    private let mapView: MKMapView = {
        let map = MKMapView()
        map.translatesAutoresizingMaskIntoConstraints = false
        map.layer.cornerRadius = 10
        map.clipsToBounds = true
        return map
    }()

    private let stack: UIStackView = {
        let stack = UIStackView()
        stack.axis = .horizontal
        stack.distribution = .equalSpacing
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()
    
    func makeLabel(text: String) -> UILabel {
        let label = UILabel()
        label.text = text
        label.font = UIFont(name: "Poppins-Medium", size: 18)
        label.textColor = UIColor.propertyButtonBackground
        return label
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupMap()
        setConstraints()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func layoutSubviews() {
        addBorder(sides: [.bottom],color: .lightGray,borderWidth: 0.5)
    }

    private func setupMap() {
        
        let leftLabel = makeLabel(text: "AD ID: 123566")
        let reportLable = makeLabel(text: "Report this AD")
        
        reportLable.font = UIFont(name: "Poppins-Bold", size: 18)
        let attributedText = NSAttributedString(
            string: "Report this AD",
            attributes: [
                .underlineStyle: NSUnderlineStyle.single.rawValue,
                .font: UIFont(name: "Poppins-Bold", size: 16)!,
                .foregroundColor: UIColor.propertyButtonBackground
            ]
        )
        reportLable.attributedText = attributedText
        
        stack.addArrangedSubview(leftLabel)
        stack.addArrangedSubview(reportLable)
        
        addSubview(mapView)
        addSubview(stack)
    }
    
    private func setConstraints() {

        NSLayoutConstraint.activate([
            // Map constraints
            mapView.leadingAnchor.constraint(equalTo: leadingAnchor),
            mapView.trailingAnchor.constraint(equalTo: trailingAnchor),
            mapView.topAnchor.constraint(equalTo: topAnchor),
            mapView.heightAnchor.constraint(equalToConstant: AppConstants.screenHeight() * 0.35),

            // Stack constraints
            stack.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 8),
            stack.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -8),
            stack.topAnchor.constraint(equalTo: mapView.bottomAnchor, constant: 16),
            stack.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -12)
        ])
    }

    func setLocation(latitude: Double, longitude: Double, title: String) {
        let coordinate = CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
        let annotation = MKPointAnnotation()
        annotation.coordinate = coordinate
        annotation.title = title
        mapView.addAnnotation(annotation)

        let region = MKCoordinateRegion(center: coordinate, latitudinalMeters: 5000, longitudinalMeters: 5000)
        mapView.setRegion(region, animated: false)
    }
}
