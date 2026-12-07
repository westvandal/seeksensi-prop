import UIKit
import WebKit

final class PropViewController: UIViewController, UIScrollViewDelegate {
    private var webView: WKWebView!

    // Hide every piece of iOS chrome we are allowed to hide.
    override var prefersStatusBarHidden: Bool { true }
    override var prefersHomeIndicatorAutoHidden: Bool { true }
    // A swipe from any edge needs a second swipe before iOS acts on it,
    // so an accidental swipe on camera won't leave the prop.
    override var preferredScreenEdgesDeferringSystemGestures: UIRectEdge { .all }
    override var supportedInterfaceOrientations: UIInterfaceOrientationMask { .portrait }

    override func loadView() {
        let config = WKWebViewConfiguration()
        config.allowsInlineMediaPlayback = true
        config.dataDetectorTypes = []
        let web = WKWebView(frame: .zero, configuration: config)
        web.isOpaque = true
        web.backgroundColor = UIColor(red: 248/255, green: 248/255, blue: 246/255, alpha: 1)
        web.scrollView.backgroundColor = web.backgroundColor
        web.scrollView.contentInsetAdjustmentBehavior = .never
        web.scrollView.isScrollEnabled = false   // the page scrolls its own results
        web.scrollView.bounces = false
        web.scrollView.delegate = self           // stops the whole page from zooming
        web.allowsLinkPreview = false
        if #available(iOS 16.4, *) { web.isInspectable = true }
        webView = web
        view = web
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        guard let folder = Bundle.main.url(forResource: "Prop", withExtension: nil) else { return }
        let page = folder.appendingPathComponent("index.html")
        webView.loadFileURL(page, allowingReadAccessTo: folder)
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        setNeedsStatusBarAppearanceUpdate()
        setNeedsUpdateOfHomeIndicatorAutoHidden()
        setNeedsUpdateOfScreenEdgesDeferringSystemGestures()
    }

    func viewForZooming(in scrollView: UIScrollView) -> UIView? { nil }
}
