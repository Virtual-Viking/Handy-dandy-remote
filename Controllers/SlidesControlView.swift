import SwiftUI

struct SlidesControlView: View {
    @EnvironmentObject private var commandSender: RemoteCommandSender

    var body: some View {
        VStack(spacing: 8) {
            Text("Slides")
                .font(.caption.bold())
                .foregroundStyle(.secondary)

            SlidePreviewStack {
                commandSender.trigger(.slides, action: .goBackward)
            } forward: {
                commandSender.trigger(.slides, action: .goForward)
            }
            .frame(height: 100)

            Button {
                commandSender.trigger(.slides, action: .togglePointer)
            } label: {
                Label("Pointer", systemImage: "hand.point.up.left.fill")
            }
            .buttonStyle(RemoteButtonStyle(background: .mint, cornerRadius: 16))
        }
        .padding(.vertical, 6)
    }
}

private struct SlidePreviewStack: View {
    let backwardAction: () -> Void
    let forwardAction: () -> Void

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(Color.gray.opacity(0.2))
                .padding(.leading, 12)
                .overlay(alignment: .bottomTrailing) {
                    SlideLabel(text: "Upcoming")
                }

            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(Color.blue.opacity(0.3))
                .padding(.trailing, 12)
                .overlay(alignment: .topLeading) {
                    SlideLabel(text: "Current")
                }

            HStack {
                Button(action: backwardAction) {
                    Image(systemName: "chevron.left")
                        .font(.title2.weight(.bold))
                        .foregroundStyle(.white)
                        .frame(width: 32, height: 48)
                }
                .background(.black.opacity(0.3))
                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                .padding(.leading, 4)

                Spacer(minLength: 8)

                Button(action: forwardAction) {
                    Image(systemName: "chevron.right")
                        .font(.title2.weight(.bold))
                        .foregroundStyle(.white)
                        .frame(width: 32, height: 48)
                }
                .background(.black.opacity(0.3))
                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                .padding(.trailing, 4)
            }
        }
    }
}

private struct SlideLabel: View {
    let text: String

    var body: some View {
        Text(text)
            .font(.system(size: 10, weight: .semibold))
            .textCase(.uppercase)
            .padding(.horizontal, 6)
            .padding(.vertical, 2)
            .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 10, style: .continuous))
            .padding(6)
    }
}

#Preview {
    SlidesControlView()
        .environmentObject(RemoteCommandSender())
}

