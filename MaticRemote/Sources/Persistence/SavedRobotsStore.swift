import Foundation

struct SavedRobot: Codable, Identifiable, Equatable {
    var id: UUID = UUID()
    var name: String
    var host: String
    var port: Int
}

final class SavedRobotsStore: ObservableObject {
    @Published private(set) var robots: [SavedRobot] = []

    private let defaultsKey = "com.mariuspoliac.maticremote.savedRobots"

    init() {
        load()
    }

    func add(_ robot: SavedRobot) {
        robots.append(robot)
        persist()
    }

    func remove(at offsets: IndexSet) {
        robots.remove(atOffsets: offsets)
        persist()
    }

    private func load() {
        guard let data = UserDefaults.standard.data(forKey: defaultsKey),
              let decoded = try? JSONDecoder().decode([SavedRobot].self, from: data) else { return }
        robots = decoded
    }

    private func persist() {
        guard let data = try? JSONEncoder().encode(robots) else { return }
        UserDefaults.standard.set(data, forKey: defaultsKey)
    }
}
