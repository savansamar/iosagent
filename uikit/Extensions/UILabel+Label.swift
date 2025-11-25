//
//  UILabel+Label.swift
//  uikit
//
//  Created by MACM72 on 25/11/25.
//

import Foundation
import UIKit

extension UILabel {

    static func make(
        _ text: String,
        font: String = "Poppins-Regular",
        size: CGFloat = 14,
        color: UIColor = .black,
        multiline: Bool = false,
        kern: CGFloat? = nil,
        alignment: NSTextAlignment = .left
    ) -> UILabel {
        let label = UILabel()
        label.textColor = color
        label.numberOfLines = multiline ? 0 : 1
        label.textAlignment = alignment
        label.font = UIFont(name: font, size: size)

        if let kernValue = kern {
            let attributed = NSMutableAttributedString(string: text)
            attributed.addAttribute(.kern, value: kernValue, range: NSRange(location: 0, length: text.count))
            label.attributedText = attributed
        } else {
            label.text = text
        }
        return label
    }
}
