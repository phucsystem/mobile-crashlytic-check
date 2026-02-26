import SwiftUI
import DatadogLogs
import DatadogRUM

struct ContentView: View {
    @State private var statusMessage = "Ready to test Datadog"
    @State private var logger: LoggerProtocol?

    var body: some View {
        VStack(spacing: 24) {
            Text(statusMessage)
                .font(.subheadline)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal)

            Spacer()

            Button(action: triggerLog) {
                Label("Trigger Log", systemImage: "text.bubble")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .tint(.blue)

            Button(action: triggerNonFatalError) {
                Label("Trigger Non-Fatal Error", systemImage: "exclamationmark.triangle")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .tint(.orange)

            Button(action: triggerFatalError) {
                Label("Trigger Fatal Error", systemImage: "xmark.octagon")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .tint(.red)

            Divider()

            Text("Performance Tests")
                .font(.headline)

            NavigationLink(destination: NetworkTestView()) {
                Label("Network Request", systemImage: "network")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .tint(.purple)

            NavigationLink(destination: HeavyComputationView()) {
                Label("Heavy Computation", systemImage: "cpu")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .tint(.green)

            NavigationLink(destination: ImageLoadingView()) {
                Label("Image Loading", systemImage: "photo.on.rectangle")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .tint(.cyan)

            Spacer()
        }
        .padding(32)
        .navigationTitle("Crashlytics Check")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            logger = Logger.create(
                with: Logger.Configuration(
                    service: "crashlytics-check",
                    name: "AppLogger",
                    networkInfoEnabled: true,
                    remoteSampleRate: 100
                )
            )
        }
    }

    private func triggerLog() {
        let message = "Test log at \(Date())"
        logger?.info(message)
        statusMessage = "Log sent: \(message)"
    }

    private func triggerNonFatalError() {
        let error = NSError(
            domain: "com.demo.crashlyticscheck",
            code: 42,
            userInfo: [NSLocalizedDescriptionKey: "Test non-fatal error at \(Date())"]
        )
        RUMMonitor.shared().addError(
            error: error,
            source: .custom,
            attributes: ["test": "non-fatal"]
        )
        statusMessage = "Non-fatal error recorded (code 42)"
    }

    private func triggerFatalError() {
        fatalError("Test fatal crash triggered at \(Date())")
    }
}

#Preview {
    ContentView()
}
