import SwiftUI

struct YoutubeControlView: View {
    @EnvironmentObject private var commandSender: RemoteCommandSender

    var body: some View {
        VStack(spacing: 10) {
            Text("YouTube Shorts")
                .font(.caption.bold())
                .foregroundStyle(.secondary)

            Button {
                commandSender.trigger(.youtube, action: .shortsPlayPause)
            } label: {
                Label("Play / Pause", systemImage: "playpause.circle.fill")
            }
            .buttonStyle(RemoteButtonStyle(background: .red))

            HStack(spacing: 8) {
                Button {
                    commandSender.trigger(.youtube, action: .shortsPrevious)
                } label: {
                    Label("Prev", systemImage: "backward.fill")
                }
                .buttonStyle(RemoteButtonStyle(background: .red.opacity(0.8), cornerRadius: 14))

                Button {
                    commandSender.trigger(.youtube, action: .shortsNext)
                } label: {
                    Label("Next", systemImage: "forward.fill")
                }
                .buttonStyle(RemoteButtonStyle(background: .red.opacity(0.8), cornerRadius: 14))
            }

            Button {
                commandSender.trigger(.youtube, action: .shortsLike)
            } label: {
                Label("Like", systemImage: "hand.thumbsup.fill")
            }
            .buttonStyle(RemoteButtonStyle(background: .purple))
        }
        .padding(.vertical, 8)
    }
}

#Preview {
    YoutubeControlView()
        .environmentObject(RemoteCommandSender())
}

