import UIKit

public enum PiosStyle {
    public static let fontName: String = "PerfectDOSVGA437"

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
}
