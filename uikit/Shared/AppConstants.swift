import UIKit

struct AppConstants {
    
    // MARK: - Get screen safely (iOS 26+)
    private static func screen(from view: UIView? = nil) -> UIScreen {
        if let screen = view?.window?.windowScene?.screen {
            return screen
        }
        if let window = UIApplication.shared.connectedScenes
            .compactMap({ $0 as? UIWindowScene })
            .flatMap({ $0.windows })
            .first(where: { $0.isKeyWindow }) {
            return window.screen
        }
        return UIScreen.main
    }
    
    // MARK: - Screen Width
    static func screenWidth(for view: UIView? = nil) -> CGFloat {
        return screen(from: view).bounds.width
    }
    
    // MARK: - Screen Height
    static func screenHeight(for view: UIView? = nil) -> CGFloat {
        return screen(from: view).bounds.height
    }
    
    // MARK: - Screen Scale
    static func screenScale(for view: UIView? = nil) -> CGFloat {
        return screen(from: view).scale
    }
}
