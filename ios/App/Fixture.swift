import SwiftUI
@main struct FixtureApp: App {
    var body: some Scene { WindowGroup { FixtureView() } }
}
struct FixtureView: View {
    @State private var count = 0
    var body: some View {
        VStack(spacing: 24) {
            Text("QA fixture").accessibilityIdentifier("qa-title")
            Text("Count: \(count)").accessibilityIdentifier("qa-count")
            Button("Increment") { count += 1 }.accessibilityIdentifier("qa-increment")
        }.padding()
    }
}
