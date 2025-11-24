import UIKit

private let imageCache = NSCache<NSURL, UIImage>()

extension UIImageView {
    func loadImage(from url: URL) {
        // Return cached image if exists
        if let cached = imageCache.object(forKey: url as NSURL) {
            self.image = cached
            return
        }
        
        // Download image asynchronously
        DispatchQueue.global(qos: .userInitiated).async {
            guard let data = try? Data(contentsOf: url),
                  let img = UIImage(data: data) else { return }

            imageCache.setObject(img, forKey: url as NSURL)

            DispatchQueue.main.async { [weak self] in
                self?.image = img
            }
        }
    }
}
