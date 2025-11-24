//
//  Apartment.swift
//  uikit
//
//  Created by MACM72 on 24/11/25.
//

import Foundation

struct ApartmentModel {
    let name: String
    let price: String?
    let imageName: String?
    let imageHeight: CGFloat?
    
    init(name: String, price: String? = nil, imageName: String? = nil, imageHeight: CGFloat? = nil) {
        self.name = name
        self.price = price
        self.imageName = imageName
        self.imageHeight = imageHeight
    }
}
let apartments: [ApartmentModel] = [
//    ApartmentModel(
//        id: UUID().uuidString,
//        name: "Sunrise Villa",
//        description: "Luxury 3 BHK with sea view",
//        price: 1200,
//        address: "123 Main St"
//    ),
//    ApartmentModel(
//        id: UUID().uuidString,
//        name: "Sunrise Villa",
//        description: "Luxury 3 BHK with sea view",
//        price: 1200,
//        address: "123 Main St"
//    ),
]
