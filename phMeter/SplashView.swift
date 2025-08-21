import SwiftUI

struct SplashView: View {
    var body: some View {
        ZStack {
            Color(.systemBackground)
                .ignoresSafeArea()
            VStack(spacing: 20) {
                // Logo estilizado que remete a pH
                ZStack {
                    Circle()
                        .fill(Color.green.opacity(0.8))
                        .frame(width: 120, height: 120)
                        .shadow(radius: 10)
                    VStack(spacing: -8) {
                        Text("pH")
                            .font(.system(size: 54, weight: .bold, design: .rounded))
                            .foregroundColor(.white)
                        Text("meter")
                            .font(.title2)
                            .foregroundColor(.white.opacity(0.8))
                    }
                }
                Text("by CaioYagi")
                    .font(.headline)
                    .foregroundColor(.secondary)
            }
        }
    }
}
