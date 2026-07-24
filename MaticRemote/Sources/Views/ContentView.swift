import SwiftUI

struct ContentView: View {
    @StateObject private var savedRobots = SavedRobotsStore()
    @StateObject private var viewModel = RobotViewModel()

    var body: some View {
        NavigationStack {
            if let robot = viewModel.connectedRobot {
                RemoteControlView(robot: robot, viewModel: viewModel)
            } else {
                ConnectView(savedRobots: savedRobots, viewModel: viewModel)
            }
        }
    }
}

#Preview {
    ContentView()
}
