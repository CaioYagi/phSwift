import SwiftUI

struct Sensor: Identifiable, Equatable {
    let id = UUID()
    var name: String
    var serialNumber: String
}

struct AvailableSensor: Identifiable, Equatable {
    let id = UUID()
    let name: String
    let serialNumber: String
}

struct ConnectSensorView: View {
    @State private var sensors: [Sensor] = []
    @State private var sensorName: String = ""
    @State private var serialNumber: String = ""
    @State private var showAddedAnimation: Bool = false
    @State private var addedSensorName: String = ""
    @ObservedObject var discovery = ESP32Discovery()

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    Text("Conectar Sensores")
                        .font(.largeTitle)
                        .bold()
                        .padding(.top)

                    // Adição manual
                    VStack(spacing: 12) {
                        HStack {
                            Image(systemName: "plus.circle.fill")
                                .font(.title2)
                                .foregroundColor(.blue)
                            Text("Adicionar manualmente")
                                .font(.headline)
                        }
                        HStack(spacing: 12) {
                            TextField("Nome do sensor", text: $sensorName)
                                .textFieldStyle(RoundedBorderTextFieldStyle())
                            TextField("Nº de série", text: $serialNumber)
                                .textFieldStyle(RoundedBorderTextFieldStyle())
                        }
                        Button {
                            if !sensorName.isEmpty && !serialNumber.isEmpty {
                                withAnimation(.spring()) {
                                    sensors.append(Sensor(name: sensorName, serialNumber: serialNumber))
                                    addedSensorName = sensorName
                                    showAddedAnimation = true
                                }
                                sensorName = ""
                                serialNumber = ""
                                DispatchQueue.main.asyncAfter(deadline: .now() + 1.2) {
                                    showAddedAnimation = false
                                }
                            }
                        } label: {
                            Label("Adicionar sensor", systemImage: "tray.and.arrow.down.fill")
                                .frame(maxWidth: .infinity)
                        }
                        .buttonStyle(.borderedProminent)
                        .disabled(sensorName.isEmpty || serialNumber.isEmpty)
                        .opacity(sensorName.isEmpty || serialNumber.isEmpty ? 0.6 : 1)
                    }
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 18)
                            .fill(Color(.systemGray6))
                            .shadow(radius: 3)
                    )
                    .padding(.horizontal)

                    if showAddedAnimation {
                        HStack {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundColor(.green)
                            Text("Sensor \(addedSensorName) adicionado!")
                                .foregroundColor(.green)
                                .bold()
                        }
                        .transition(.scale)
                    }

                    // Sensores já conectados
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Sensores Conectados")
                            .font(.title2)
                            .bold()
                            .padding(.leading, 8)

                        if sensors.isEmpty {
                            Text("Nenhum sensor conectado.")
                                .foregroundColor(.secondary)
                                .padding(.leading, 8)
                        } else {
                            ForEach(sensors) { sensor in
                                SensorCard(sensor: sensor)
                            }
                        }
                    }
                    .padding(.horizontal)

                    Divider().padding(.vertical, 16)

                    // Sensores disponíveis na rede
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Disponíveis no momento (WiFi)")
                            .font(.title2)
                            .bold()
                            .padding(.leading, 8)

                        if discovery.foundDevices.isEmpty {
                            Text("Nenhum ESP32 encontrado na rede.")
                                .foregroundColor(.secondary)
                                .padding(.leading, 8)
                        } else {
                            ForEach(discovery.foundDevices) { sensor in
                                AvailableSensorCard(
                                    sensor: AvailableSensor(name: sensor.name, serialNumber: sensor.serialNumber),
                                    isConnected: sensors.contains { $0.serialNumber == sensor.serialNumber }
                                ) {
                                    if !sensors.contains(where: { $0.serialNumber == sensor.serialNumber }) {
                                        withAnimation(.spring()) {
                                            sensors.append(Sensor(name: sensor.name, serialNumber: sensor.serialNumber))
                                            addedSensorName = sensor.name
                                            showAddedAnimation = true
                                        }
                                        DispatchQueue.main.asyncAfter(deadline: .now() + 1.2) {
                                            showAddedAnimation = false
                                        }
                                    }
                                }
                            }
                        }
                    }
                    .padding(.horizontal)

                    Spacer(minLength: 40)
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .onAppear { discovery.startDiscovery() }
            .onDisappear { discovery.stopDiscovery() }
        }
    }
}

// Card para sensor conectado
struct SensorCard: View {
    var sensor: Sensor

    var body: some View {
        HStack {
            Image(systemName: "sensor.tag.radiowaves.forward")
                .font(.title2)
                .foregroundColor(.blue)
            VStack(alignment: .leading) {
                Text(sensor.name)
                    .font(.headline)
                Text("Serial: \(sensor.serialNumber)")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            Spacer()
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 14)
                .fill(Color.white)
                .shadow(color: Color(.systemGray3), radius: 2, x: 0, y: 2)
        )
        .padding(.vertical, 2)
    }
}

// Card para sensor disponível
struct AvailableSensorCard: View {
    var sensor: AvailableSensor
    var isConnected: Bool
    var onConnect: () -> Void

    var body: some View {
        HStack {
            Image(systemName: isConnected ? "checkmark.circle.fill" : "dot.radiowaves.left.and.right")
                .font(.title2)
                .foregroundColor(isConnected ? .green : .blue)
            VStack(alignment: .leading) {
                Text(sensor.name)
                    .font(.body)
                Text("Serial: \(sensor.serialNumber)")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            Spacer()
            if !isConnected {
                Button {
                    onConnect()
                } label: {
                    Label("Conectar", systemImage: "link")
                        .font(.caption)
                }
                .buttonStyle(.bordered)
            } else {
                Text("Conectado")
                    .foregroundColor(.green)
                    .font(.caption)
                    .bold()
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 14)
                .fill(Color(.systemGray6))
                .shadow(color: Color(.systemGray3), radius: 1, x: 0, y: 1)
        )
        .padding(.vertical, 2)
    }
}
struct ContentView_Previewsconnect: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
