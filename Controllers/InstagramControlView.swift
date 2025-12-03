import SwiftUI

struct InstagramControlView: View {
    @EnvironmentObject private var commandSender: RemoteCommandSender

    var body: some View {
        VStack(spacing: 10) {
            Text("Instagram")
                .font(.caption.bold())
                .foregroundStyle(.secondary)

            Button {
                commandSender.trigger(.instagram, action: .scrollUp)
            } label: {
                Label("Scroll Up", systemImage: "arrowtriangle.up.fill")
                    .labelStyle(.iconOnly)
            }
            .buttonStyle(RemoteButtonStyle(background: .indigo))

            HStack(spacing: 8) {
                Button {
                    commandSender.trigger(.instagram, action: .like)
                } label: {
                    Label("Like", systemImage: "heart.fill")
                }
                .buttonStyle(RemoteButtonStyle(background: .pink, cornerRadius: 14))

                Button {
                    commandSender.trigger(.instagram, action: .save)
                } label: {
                    Label("Save", systemImage: "bookmark.fill")
                }
                .buttonStyle(RemoteButtonStyle(background: .orange, cornerRadius: 14))
            }

            Button {
                commandSender.trigger(.instagram, action: .scrollDown)
            } label: {
                Label("Scroll Down", systemImage: "arrowtriangle.down.fill")
                    .labelStyle(.iconOnly)
            }
            .buttonStyle(RemoteButtonStyle(background: .indigo))
        }
        .padding(.vertical, 8)
    }
}

#Preview {
    InstagramControlView()
        .environmentObject(RemoteCommandSender())
}

