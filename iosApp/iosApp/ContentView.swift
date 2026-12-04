import DigimonComposeShared
import SwiftUI
import UIKit

/// Mounts the shared Kotlin controller in SwiftUI. Compose owns screen updates.
///
/// - Author: Stefan Bayne
/// - Since: 2026-10-19
private struct ComposeView: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> UIViewController {
        MainViewControllerKt.createMainViewController()
    }

    func updateUIViewController(_ controller: UIViewController, context: Context) {}
}

/// Leaves the window insets to the shared Compose layout.
struct ContentView: View {
    var body: some View {
        ComposeView().ignoresSafeArea()
    }
}
