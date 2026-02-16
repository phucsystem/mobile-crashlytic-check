import SwiftUI
import FirebaseCore
import FirebaseCrashlytics

struct ContentView: View {
    @State private var statusMessage = "Ready to test Crashlytics"

    private var isFirebaseConfigured: Bool {
        FirebaseApp.app() != nil
    }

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
    }

    private func triggerLog() {
        guard isFirebaseConfigured else {
            statusMessage = "Firebase not configured — add GoogleService-Info.plist"
            return
        }
        let message = "Test log at \(Date())"
        Crashlytics.crashlytics().log(message)
        statusMessage = "Log sent: \(message)"
    }

    private func triggerNonFatalError() {
        guard isFirebaseConfigured else {
            statusMessage = "Firebase not configured — add GoogleService-Info.plist"
            return
        }
        let error = NSError(
            domain: "com.demo.crashlyticscheck",
            code: 42,
            userInfo: [NSLocalizedDescriptionKey: "Test non-fatal error at \(Date())"]
        )
        Crashlytics.crashlytics().record(error: error)
        statusMessage = "Non-fatal error recorded (code 42)"
    }

    private func triggerFatalError() {
        fatalError("Test fatal crash triggered at \(Date())")
    }
}

#Preview {
    ContentView()
}
