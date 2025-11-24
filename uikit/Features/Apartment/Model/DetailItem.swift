//
//  DetailItem.swift
//  uikit
//
//  Created by MACM72 on 24/11/25.
//

import Foundation

struct DetailItem {
    static let rowHeight: CGFloat = 50
    
    let title: String
    let value: String

    static let detailsData: [DetailItem] = [
        .init(title: "Type", value: "Builder Floors"),
        .init(title: "Bedrooms", value: "3"),
        .init(title: "Bathrooms", value: "3"),
        .init(title: "Furnishing", value: "Unfurnished"),
        .init(title: "Construction Status", value: "Ready to Move"),
        .init(title: "Listed by", value: "Builder"),
        .init(title: "Super Builtup area (ft²)", value: "1800"),
        .init(title: "Carpet Area (ft²)", value: "1050"),
        .init(title: "Total Floors", value: "14")
    ]
}
