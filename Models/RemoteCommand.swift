import Foundation

enum RemoteScenario: String, Codable {
    case instagram
    case slides
    case youtube
}

enum RemoteAction: String, Codable {
    // Instagram
    case scrollUp
    case scrollDown
    case like
    case save

    // Slides
    case goForward
    case goBackward
    case togglePointer

    // Youtube
    case shortsNext
    case shortsPrevious
    case shortsLike
    case shortsPlayPause
}

struct RemoteCommand: Codable {
    let scenario: RemoteScenario
    let action: RemoteAction

    var payload: [String: Any] {
        [
            "scenario": scenario.rawValue,
            "action": action.rawValue
        ]
    }
}

