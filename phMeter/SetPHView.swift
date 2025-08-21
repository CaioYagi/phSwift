import SwiftUI
import UserNotifications

struct SetPHView: View {
    @State private var phLimit: Double = 7.0
    @State private var currentPH: Double = 6.2 // Simulado
    @State private var notificationSent = false

    var body: some View {
        VStack(spacing: 24) {
            Text("Set pH Limit")
                .font(.title2)
                .bold()
            HStack {
                Text("Limit:")
                Slider(value: $phLimit, in: 0...14, step: 0.1)
                Text(String(format: "%.1f", phLimit))
            }
            .padding()

            Text("Current pH: \(String(format: "%.1f", currentPH))")
                .font(.title)
                .bold()
                .padding(.bottom, 20)

        }
        .padding()
        .onAppear {
            requestNotificationPermission()
        }
    }

    func checkLimit() {
        if currentPH > phLimit && !notificationSent {
            sendNotification(title: "pH Alert", body: "pH passou do limite!")
            notificationSent = true
        } else {
            notificationSent = false
        }
    }

    func requestNotificationPermission() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound]) { _, _ in }
    }

    func sendNotification(title: String, body: String) {
        let content = UNMutableNotificationContent()
        content.title = title
        content.body = body
        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 1, repeats: false)
        let request = UNNotificationRequest(identifier: "phLimit", content: content, trigger: trigger)
        UNUserNotificationCenter.current().add(request, withCompletionHandler: nil)
    }
}

struct ContentView_Previewsph: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
