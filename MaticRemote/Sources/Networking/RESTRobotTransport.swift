import Foundation

// Generic JSON-over-HTTP transport for a robot reachable on the local
// network. This is the one file you need to replace once you know your
// Matic robot's real local API (Matic has not published one publicly).
final class RESTRobotTransport: RobotTransport {
    private let baseURL: URL
    private let session: URLSession

    init(host: String, port: Int = 80, useHTTPS: Bool = false, session: URLSession = .shared) throws {
        var components = URLComponents()
        components.scheme = useHTTPS ? "https" : "http"
        components.host = host
        components.port = port
        guard let url = components.url else {
            throw RobotTransportError.invalidAddress
        }
        self.baseURL = url
        self.session = session
    }

    func send(_ command: RobotCommand) async throws {
        var request = URLRequest(url: baseURL.appendingPathComponent(command.endpoint))
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = try JSONSerialization.data(withJSONObject: command.payload)

        let (_, response) = try await session.data(for: request)
        guard let http = response as? HTTPURLResponse, (200..<300).contains(http.statusCode) else {
            let code = (response as? HTTPURLResponse)?.statusCode ?? -1
            throw RobotTransportError.requestFailed(code)
        }
    }

    func fetchStatus() async throws -> RobotStatus {
        let request = URLRequest(url: baseURL.appendingPathComponent("/api/v1/status"))
        let (data, response) = try await session.data(for: request)
        guard let http = response as? HTTPURLResponse, (200..<300).contains(http.statusCode) else {
            let code = (response as? HTTPURLResponse)?.statusCode ?? -1
            throw RobotTransportError.requestFailed(code)
        }
        do {
            var status = try JSONDecoder().decode(RobotStatus.self, from: data)
            status.isConnected = true
            return status
        } catch {
            throw RobotTransportError.decodingFailed
        }
    }
}
