import SwiftUI

@main
struct HandyDandyRemote_Watch_AppApp: App {
    @StateObject private var commandSender = RemoteCommandSender()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(commandSender)
        }
    }
}

