import SwiftUI

struct RemoteControlView: View {
    let robot: SavedRobot
    @ObservedObject var viewModel: RobotViewModel

    @State private var speed: Double = 0.5

    var body: some View {
        VStack(spacing: 24) {
            statusBar

            dPad

            HStack(spacing: 16) {
                actionButton("Clean", systemImage: "sparkles") {
                    viewModel.send(.startCleaning)
                }
                actionButton("Stop", systemImage: "stop.fill") {
                    viewModel.send(.stop)
                }
                actionButton("Dock", systemImage: "bolt.car") {
                    viewModel.send(.returnToDock)
                }
            }

            VStack {
                Text("Speed: \(Int(speed * 100))%")
                Slider(value: $speed, in: 0...1, step: 0.1) { editing in
                    if !editing {
                        viewModel.send(.setSpeed(speed))
                    }
                }
            }
            .padding(.horizontal)

            Spacer()
        }
        .padding()
        .navigationTitle(robot.name)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Disconnect") {
                    viewModel.disconnect()
                }
            }
        }
        .alert("Error", isPresented: .constant(viewModel.errorMessage != nil), actions: {
            Button("OK") { viewModel.errorMessage = nil }
        }, message: {
            Text(viewModel.errorMessage ?? "")
        })
    }

    private var statusBar: some View {
        HStack {
            Label(viewModel.status.isConnected ? "Connected" : "Offline",
                  systemImage: viewModel.status.isConnected ? "wifi" : "wifi.slash")
                .foregroundStyle(viewModel.status.isConnected ? .green : .red)
            Spacer()
            if let battery = viewModel.status.batteryPercent {
                Label("\(battery)%", systemImage: "battery.100")
            }
            Text(viewModel.status.state.rawValue.capitalized)
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .font(.callout)
    }

    private var dPad: some View {
        VStack(spacing: 8) {
            directionButton(.forward, systemImage: "chevron.up")
            HStack(spacing: 8) {
                directionButton(.left, systemImage: "chevron.left")
                directionButton(.backward, systemImage: "chevron.down")
                directionButton(.right, systemImage: "chevron.right")
            }
        }
    }

    private func directionButton(_ direction: Direction, systemImage: String) -> some View {
        Button {
            viewModel.send(.move(direction))
        } label: {
            Image(systemName: systemImage)
                .font(.title)
                .frame(width: 64, height: 64)
                .background(.thinMaterial, in: RoundedRectangle(cornerRadius: 16))
        }
        .buttonRepeatBehavior(.enabled)
    }

    private func actionButton(_ title: String, systemImage: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            VStack {
                Image(systemName: systemImage).font(.title2)
                Text(title).font(.caption)
            }
            .frame(width: 80, height: 64)
            .background(.thinMaterial, in: RoundedRectangle(cornerRadius: 16))
        }
    }
}
