import SwiftUI

struct SetPHView: View {
    var body: some View {
        Text("Set pH Screen")
    }
}

struct BetweenPHView: View {
    var body: some View {
        Text("Between pHs Screen")
    }
}

struct ConnectSensorView: View {
    var body: some View {
        Text("Connect Sensor Screen")
    }
}

struct ContentView: View {
    var body: some View {
        TabView {
            SetPHView()
                .tabItem {
                    Image(systemName: "exclamationmark.triangle")
                    Text("Set pH")
                }
            BetweenPHView()
                .tabItem {
                    Image(systemName: "arrow.left.and.right")
                    Text("Between pHs")
                }
            ConnectSensorView()
                .tabItem {
                    Image(systemName: "sensor.tag.radiowaves.forward")
                    Text("Connect sensor")
                }
        }
        .accentColor(.blue)
    }
}
import SwiftUI@main
struct MyApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}Image(systemName: "antenna.radiowaves.left.and.right")import SwiftUI

struct SetPHView: View {
    var body: some View {
        Text("Set pH Screen")
    }
}

struct BetweenPHView: View {
    var body: some View {
        Text("Between pHs Screen")
    }
}

struct ConnectSensorView: View {
    var body: some View {
        Text("Connect Sensor Screen")
    }
}

struct ContentView: View {
    var body: some View {
        TabView {
            SetPHView()
                .tabItem {
                    Image(systemName: "exclamationmark.triangle")
                    Text("Set pH")
                }
            BetweenPHView()
                .tabItem {
                    Image(systemName: "arrow.left.and.right")
                    Text("Between pHs")
                }
            ConnectSensorView()
                .tabItem {
                    Image(systemName: "antenna.radiowaves.left.and.right") // Ícone corrigido
                    Text("Connect sensor")
                }
        }
        .accentColor(.blue)
    }
}

@main
struct MyApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}