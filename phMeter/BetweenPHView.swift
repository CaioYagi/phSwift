import SwiftUI
import UserNotifications

struct BetweenPHView: View {
    @State private var minPH: Double = 5.0
    @State private var maxPH: Double = 8.0
    @State private var currentPH: Double = 6.2 // Simulado
    @State private var notificationSent = false

    var body: some View {
        VStack(spacing: 24) {
            Text("Set pH Range")
                .font(.title2)
                .bold()
            HStack {
                Text("Min:")
                Slider(value: $minPH, in: 0...maxPH, step: 0.1)
                Text(String(format: "%.1f", minPH))
            }
            HStack {
                Text("Max:")
                Slider(value: $maxPH, in: minPH...14, step: 0.1)
                Text(String(format: "%.1f", maxPH))
            }
            .padding()

            Text("Current pH: \(String(format: "%.1f", currentPH))")
                .font(.title)
                .bold()
                .padding(.bottom, 20)

            Button("Simulate pH Change") {
                currentPH = Double.random(in: 0...14)
                checkRange()
            }
            .buttonStyle(.borderedProminent)
            .padding()

            Spacer()
        }
        .padding()
        .onAppear {
            requestNotificationPermission()
        }
    }

    func checkRange() {
        if (currentPH < minPH || currentPH > maxPH) && !notificationSent {
            sendNotification(title: "pH Alert", body: "pH saiu da faixa definida!")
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
        let request = UNNotificationRequest(identifier: "phRange", content: content, trigger: trigger)
        UNUserNotificationCenter.current().add(request, withCompletionHandler: nil)
    }
}
