import SwiftUI

struct ConnectView: View {
    @ObservedObject var savedRobots: SavedRobotsStore
    @ObservedObject var viewModel: RobotViewModel

    @State private var name = ""
    @State private var host = ""
    @State private var port = "80"

    var body: some View {
        Form {
            Section("Add a robot") {
                TextField("Name (e.g. Living Room)", text: $name)
                TextField("IP address or hostname", text: $host)
                    .keyboardType(.URL)
                    .autocorrectionDisabled()
                    .textInputAutocapitalization(.never)
                TextField("Port", text: $port)
                    .keyboardType(.numberPad)
                Button("Save & Connect") {
                    saveAndConnect()
                }
                .disabled(host.isEmpty)
            }

            if !savedRobots.robots.isEmpty {
                Section("Saved robots") {
                    ForEach(savedRobots.robots) { robot in
                        Button {
                            viewModel.connect(to: robot)
                        } label: {
                            VStack(alignment: .leading) {
                                Text(robot.name).font(.headline)
                                Text("\(robot.host):\(robot.port)")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                        }
                    }
                    .onDelete(perform: savedRobots.remove)
                }
            }

            if let error = viewModel.errorMessage {
                Section {
                    Text(error).foregroundStyle(.red)
                }
            }
        }
        .navigationTitle("Matic Remote")
        .overlay {
            if viewModel.isConnecting {
                ProgressView("Connecting…")
            }
        }
    }

    private func saveAndConnect() {
        let robot = SavedRobot(
            name: name.isEmpty ? host : name,
            host: host,
            port: Int(port) ?? 80
        )
        savedRobots.add(robot)
        viewModel.connect(to: robot)
    }
}
