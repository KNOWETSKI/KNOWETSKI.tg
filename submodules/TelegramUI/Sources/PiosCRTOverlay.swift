import UIKit
import Display

private final class PiosCRTWindow: UIWindow {
    override func hitTest(_ point: CGPoint, with event: UIEvent?) -> UIView? {
        return nil
    }
}

private final class PiosCRTView: UIView {
    private let vignetteLayer = CAGradientLayer()
    private let tickerView = UIView()
    private let tickerLabel = UILabel()

    override init(frame: CGRect) {
        super.init(frame: frame)

        self.isUserInteractionEnabled = false
        self.backgroundColor = UIColor(patternImage: PiosCRTView.scanlineImage())

        self.vignetteLayer.type = .radial
        self.vignetteLayer.colors = [
            UIColor(white: 0.0, alpha: 0.0).cgColor,
            UIColor(white: 0.0, alpha: 0.35).cgColor
        ]
        self.vignetteLayer.locations = [0.7, 1.0]
        self.vignetteLayer.startPoint = CGPoint(x: 0.5, y: 0.5)
        self.vignetteLayer.endPoint = CGPoint(x: 1.0, y: 1.0)
        self.layer.addSublayer(self.vignetteLayer)

        self.tickerView.isUserInteractionEnabled = false
        self.tickerView.clipsToBounds = true
        self.tickerView.backgroundColor = UIColor(red: 0.898, green: 0.0, blue: 0.102, alpha: 1.0)
        self.tickerLabel.text = String(repeating: "SUPER HOT ", count: 14)
        self.tickerLabel.font = UIFont(name: PiosStyle.fontName, size: 10.666667) ?? UIFont.systemFont(ofSize: 10.0)
        self.tickerLabel.textColor = UIColor.black
        self.tickerLabel.numberOfLines = 1
        self.tickerLabel.lineBreakMode = .byClipping
        self.tickerView.addSubview(self.tickerLabel)
        self.addSubview(self.tickerView)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        self.vignetteLayer.frame = self.bounds

        let tickerHeight: CGFloat = 11.0
        let top = max(0.0, self.safeAreaInsets.top - 1.0)
        self.tickerView.frame = CGRect(x: 0.0, y: top, width: self.bounds.width, height: tickerHeight)
        self.tickerLabel.frame = CGRect(x: 0.0, y: 0.0, width: self.bounds.width * 3.0, height: tickerHeight)
    }

    private static func scanlineImage() -> UIImage {
        let renderer = UIGraphicsImageRenderer(size: CGSize(width: 1.0, height: 3.0))
        return renderer.image { context in
            UIColor(white: 0.0, alpha: 0.35).setFill()
            context.fill(CGRect(x: 0.0, y: 0.0, width: 1.0, height: 1.0))
        }
    }
}

private nonisolated(unsafe) var piosCRTWindowStorage: UIWindow?

public enum PiosCRTOverlay {
    public static func install(windowScene: UIWindowScene?) {
        guard let windowScene = windowScene else {
            return
        }
        if piosCRTWindowStorage != nil {
            return
        }
        let window = PiosCRTWindow(windowScene: windowScene)
        window.frame = windowScene.screen.bounds
        window.windowLevel = UIWindow.Level(rawValue: UIWindow.Level.alert.rawValue + 1.0)
        window.backgroundColor = .clear
        window.isUserInteractionEnabled = false

        let controller = UIViewController()
        controller.view = PiosCRTView(frame: window.bounds)
        window.rootViewController = controller
        window.isHidden = false

        piosCRTWindowStorage = window
    }
}
