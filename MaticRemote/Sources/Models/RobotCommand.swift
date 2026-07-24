import Foundation

enum Direction: String, Codable {
    case forward, backward, left, right
}

// The endpoint/payload shapes below are placeholders — Matic has no published
// local-control API at the time of writing. Adjust these to match your
// robot's real API once you've identified it. See MaticRemote/README.md.
enum RobotCommand {
    case move(Direction)
    case stop
    case startCleaning
    case returnToDock
    case setSpeed(Double) // 0.0 ... 1.0

    var endpoint: String {
        switch self {
        case .move: return "/api/v1/move"
        case .stop: return "/api/v1/stop"
        case .startCleaning: return "/api/v1/clean/start"
        case .returnToDock: return "/api/v1/dock"
        case .setSpeed: return "/api/v1/speed"
        }
    }

    var payload: [String: Any] {
        switch self {
        case .move(let direction):
            return ["direction": direction.rawValue]
        case .setSpeed(let value):
            return ["speed": value]
        case .stop, .startCleaning, .returnToDock:
            return [:]
        }
    }
}
