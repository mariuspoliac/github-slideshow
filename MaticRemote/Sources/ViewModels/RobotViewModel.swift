import Foundation
import Combine

@MainActor
final class RobotViewModel: ObservableObject {
    @Published var status = RobotStatus()
    @Published var isConnecting = false
    @Published var errorMessage: String?
    @Published var connectedRobot: SavedRobot?

    private var transport: RobotTransport?
    private var statusTask: Task<Void, Never>?

    func connect(to robot: SavedRobot) {
        errorMessage = nil
        isConnecting = true
        defer { isConnecting = false }
        do {
            transport = try RESTRobotTransport(host: robot.host, port: robot.port)
            connectedRobot = robot
            startStatusPolling()
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func disconnect() {
        statusTask?.cancel()
        transport = nil
        connectedRobot = nil
        status = RobotStatus()
    }

    func send(_ command: RobotCommand) {
        guard let transport else { return }
        Task {
            do {
                try await transport.send(command)
            } catch {
                errorMessage = error.localizedDescription
            }
        }
    }

    private func startStatusPolling() {
        statusTask?.cancel()
        statusTask = Task { [weak self] in
            guard let self else { return }
            while !Task.isCancelled {
                await self.refreshStatus()
                try? await Task.sleep(nanoseconds: 2_000_000_000)
            }
        }
    }

    private func refreshStatus() async {
        guard let transport else { return }
        do {
            status = try await transport.fetchStatus()
        } catch {
            status.isConnected = false
            errorMessage = error.localizedDescription
        }
    }
}
