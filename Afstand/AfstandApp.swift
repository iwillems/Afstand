import SwiftUI

@main
struct AfstandApp: App {
    var body: some Scene {
        WindowGroup {
            MapWebView()
                .ignoresSafeArea(edges: .bottom)
                #if os(macOS)
                .frame(minWidth: 640, minHeight: 480)
                #endif
        }
    }
}
