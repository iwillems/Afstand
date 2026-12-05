import SwiftUI
import WebKit

/// Toont de meetpagina (index.html uit de app) in een WKWebView.
/// De baseURL staat op de GitHub Pages-site, zodat de Google Maps-sleutel
/// (beperkt tot https://iwillems.github.io/*) ook in de app werkt.
struct MapWebView {
    static let baseURL = URL(string: "https://iwillems.github.io/Afstand/")!

    func makeWebView() -> WKWebView {
        let web = WKWebView(frame: .zero, configuration: WKWebViewConfiguration())
        #if DEBUG
        if #available(iOS 16.4, macOS 13.3, *) { web.isInspectable = true }
        #endif
        if let url = Bundle.main.url(forResource: "index", withExtension: "html"),
           let html = try? String(contentsOf: url, encoding: .utf8) {
            web.loadHTMLString(html, baseURL: Self.baseURL)
        } else {
            web.loadHTMLString("<p>index.html ontbreekt in de app.</p>", baseURL: nil)
        }
        return web
    }
}

#if os(macOS)
extension MapWebView: NSViewRepresentable {
    func makeNSView(context: Context) -> WKWebView { makeWebView() }
    func updateNSView(_ nsView: WKWebView, context: Context) {}
}
#else
extension MapWebView: UIViewRepresentable {
    func makeUIView(context: Context) -> WKWebView { makeWebView() }
    func updateUIView(_ uiView: WKWebView, context: Context) {}
}
#endif
