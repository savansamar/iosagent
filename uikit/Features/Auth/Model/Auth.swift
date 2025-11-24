import Foundation
import UIKit

enum SelectionType {
    case mosque
    case university
    case none
}

struct Auth {
    var mosqueName: String = ""
    var address: String = ""
    var firstName: String = ""
    var lastName: String = ""
    var email: String = ""
    var password: String = ""
    var confirmPassword: String = ""
    var mobilePassword: String = ""
    var selectedType: SelectionType = .none
}
