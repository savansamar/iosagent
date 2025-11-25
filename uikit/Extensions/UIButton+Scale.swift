//
//  UIButton+Scale.swift
//  uikit
//
//  Created by MACM72 on 25/11/25.
//


import UIKit

extension UIButton {

    /// Animate scale-down then scale-up, then trigger callback
    func animatePress(completion: @escaping () -> Void) {
        // Scale down
        UIView.animate(withDuration: 0.06, delay: 0, options: [.curveEaseOut]) {
            self.transform = CGAffineTransform(scaleX: 0.92, y: 0.92)
        } completion: { _ in
            // Scale up
            UIView.animate(withDuration: 0.12, delay: 0, options: [.curveEaseOut]) {
                self.transform = .identity
            } completion: { _ in
                completion()     // <-- Trigger action AFTER scale-up
            }
        }
    }
}
