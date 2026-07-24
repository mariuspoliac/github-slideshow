import Foundation

struct RobotStatus: Codable, Equatable {
    enum State: String, Codable {
        case idle, cleaning, returning, docked, error, unknown
    }

    var state: State = .unknown
    var batteryPercent: Int? = nil
    var isConnected: Bool = false
}
