//
//  AuthViewModel.swift
//  uikit
//
//  Created by MACM72 on 18/11/25.
//

import UIKit

class AuthViewModel {
    
    // MARK: - Input
    var input = Auth()
    
    // MARK: - Output / Bindings
    var onSelectionChanged: ((SelectionType) -> Void)?
    var onRegisterTapped: (() -> Void)?
    
    // MARK: - Handle selection
    func selectType(_ type: SelectionType) {
        input.selectedType = type
        onSelectionChanged?(type)
    }
    
    // MARK: - Handle register action
    func register() {
        // Add validation logic here
        print("Register pressed with data:")
        print(input)
        onRegisterTapped?()
    }
}
