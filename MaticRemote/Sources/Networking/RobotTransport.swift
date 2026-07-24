import Foundation

protocol RobotTransport {
    func send(_ command: RobotCommand) async throws
    func fetchStatus() async throws -> RobotStatus
}

enum RobotTransportError: LocalizedError {
    case invalidAddress
    case requestFailed(Int)
    case decodingFailed

    var errorDescription: String? {
        switch self {
        case .invalidAddress:
            return "Enter a valid IP address or hostname for your robot."
        case .requestFailed(let code):
            return "The robot responded with an unexpected status code (\(code))."
        case .decodingFailed:
            return "Could not understand the robot's response."
        }
    }
}
