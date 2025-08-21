import SwiftUI

struct ContentView: View {
    var body: some View {
        // Seu TabView, como já montado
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

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
