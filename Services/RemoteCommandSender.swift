import Foundation
import WatchConnectivity
import WatchKit

final class RemoteCommandSender: NSObject, ObservableObject {
    private var session: WCSession?

    override init() {
        super.init()
        configureSession()
    }

    func trigger(_ scenario: RemoteScenario, action: RemoteAction) {
        let command = RemoteCommand(scenario: scenario, action: action)
        send(command)
        WKInterfaceDevice.current().play(.click)
    }

    private func configureSession() {
        guard WCSession.isSupported() else { return }
        let session = WCSession.default
        session.delegate = self
        session.activate()
        self.session = session
    }

    private func send(_ command: RemoteCommand) {
        guard let session = session, session.isReachable else { return }
        session.sendMessage(command.payload, replyHandler: nil, errorHandler: nil)
    }
}

extension RemoteCommandSender: WCSessionDelegate {
    func session(_ session: WCSession, activationDidCompleteWith activationState: WCSessionActivationState, error: Error?) {
        // No-op: placeholders for future logging or UI feedback.
    }

    func sessionReachabilityDidChange(_ session: WCSession) {
        // Could update UI state later if needed.
    }
}

