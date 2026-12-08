import SwiftUI

@main
struct SpinCounterApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    @State private var count = 0

    var body: some View {
        VStack(spacing: 30) {
            Text("Đếm Vòng Quay")
                .font(.title2)
                .foregroundColor(.secondary)

            Text("\(count)")
                .font(.system(size: 80, weight: .bold, design: .rounded))

            HStack(spacing: 20) {
                Button("Reset") {
                    count = 0
                }
                .buttonStyle(.bordered)
                .tint(.red)
                .controlSize(.large)

                Button("+1 Vòng") {
                    count += 1
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
            }
        }
        .padding()
    }
}
