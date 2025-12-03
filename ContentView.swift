import SwiftUI

struct ContentView: View {
    @State private var selection = 0

    var body: some View {
        TabView(selection: $selection) {
            InstagramControlView()
                .tag(0)

            SlidesControlView()
                .tag(1)

            YoutubeControlView()
                .tag(2)
        }
        .tabViewStyle(.page)
        .indexViewStyle(.page(backgroundDisplayMode: .always))
        .animation(.easeInOut(duration: 0.25), value: selection)
    }
}

#Preview {
    ContentView()
        .environmentObject(RemoteCommandSender())
}

