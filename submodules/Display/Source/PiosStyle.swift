import UIKit

public enum PiosStyle {
    public static let fontName: String = "PerfectDOSVGA437"

    // Плоские квадратные панели вместо «стекла» (рамка и фон из макета).
    public static let flatGlass: Bool = true

    public static func font(size: CGFloat) -> UIFont? {
        // Растровый шрифт чёткий при размерах, кратных 16/3 pt (экран @3x): 10.67, 16, 32.
        let pixelSize: CGFloat
        if size < 12.0 {
            pixelSize = 10.666667
        } else if size < 22.0 {
            pixelSize = 16.0
        } else {
            pixelSize = 32.0
        }
        return UIFont(name: PiosStyle.fontName, size: pixelSize)
    }

    public static func flatGlassImage(imageSize: CGSize, innerRect: CGRect) -> UIImage {
        let renderer = UIGraphicsImageRenderer(size: imageSize)
        let image = renderer.image { context in
            let cgContext = context.cgContext
            cgContext.setFillColor(UIColor(white: 0.0, alpha: 0.82).cgColor)
            cgContext.fill(innerRect)
            cgContext.setStrokeColor(UIColor(red: 0.561, green: 0.890, blue: 0.961, alpha: 1.0).cgColor)
            cgContext.setLineWidth(1.0)
            cgContext.stroke(innerRect.insetBy(dx: 0.5, dy: 0.5))
        }
        // Растягивается по центральному пикселю: рамка по краям остаётся тонкой при любом размере панели.
        return image.stretchableImage(withLeftCapWidth: Int(imageSize.width / 2.0), topCapHeight: Int(imageSize.height / 2.0))
    }
}
