import SwiftUI

struct ContentView: View {
    @StateObject private var locationManager = LocationManager()
    @State private var useMph = false

    private var speedKmh: Double {
        max(0, locationManager.speed) * 3.6
    }

    private var speedMph: Double {
        max(0, locationManager.speed) * 2.23694
    }

    var body: some View {
        VStack(spacing: 30) {
            Text("Current Speed")
                .font(.title)
                .foregroundStyle(.secondary)

            Text(String(format: "%.1f", useMph ? speedMph : speedKmh))
                .font(.system(size: 90, weight: .bold, design: .rounded))
                .monospacedDigit()

            Text(useMph ? "mph" : "km/h")
                .font(.title2)
                .foregroundStyle(.secondary)

            Button {
                useMph.toggle()
            } label: {
                Text(useMph ? "Switch to km/h" : "Switch to mph")
                    .font(.headline)
                    .padding(.horizontal, 24)
                    .padding(.vertical, 12)
                    .background(.blue)
                    .foregroundStyle(.white)
                    .clipShape(Capsule())
            }

            if locationManager.authorizationStatus == .denied || locationManager.authorizationStatus == .restricted {
                Text("Location permission is required.\nPlease enable it in Settings.")
                    .multilineTextAlignment(.center)
                    .foregroundStyle(.red)
                    .padding()
            } else if locationManager.speed < 0 {
                Text("Waiting for GPS signal…")
                    .foregroundStyle(.secondary)
            }
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemBackground))
    }
}

#Preview {
    ContentView()
}
