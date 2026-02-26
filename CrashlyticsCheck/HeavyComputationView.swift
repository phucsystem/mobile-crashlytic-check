import SwiftUI
import DatadogRUM

struct HeavyComputationView: View {
    @State private var statusMessage = "Tap to run a heavy computation with RUM action tracking"
    @State private var result = ""
    @State private var isComputing = false

    var body: some View {
        VStack(spacing: 20) {
            Text(statusMessage)
                .font(.subheadline)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)

            if isComputing {
                ProgressView()
            }

            Button(action: runComputation) {
                Label("Run Computation", systemImage: "function")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .tint(.green)
            .disabled(isComputing)

            if !result.isEmpty {
                Text(result)
                    .font(.caption)
                    .monospaced()
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(8)
            }

            Spacer()
        }
        .padding(24)
        .navigationTitle("Heavy Computation")
    }

    private func runComputation() {
        isComputing = true
        statusMessage = "Computing..."

        RUMMonitor.shared().startAction(
            type: .custom,
            name: "heavy_computation",
            attributes: ["iterations": "1000000"]
        )

        DispatchQueue.global(qos: .userInitiated).async {
            let startTime = CFAbsoluteTimeGetCurrent()

            var sum: Double = 0
            for index in 1...1_000_000 {
                sum += sqrt(Double(index)) * sin(Double(index))
            }

            let elapsed = CFAbsoluteTimeGetCurrent() - startTime

            RUMMonitor.shared().stopAction(
                type: .custom,
                name: "heavy_computation",
                attributes: ["duration_seconds": String(format: "%.3f", elapsed)]
            )

            DispatchQueue.main.async {
                isComputing = false
                result = String(format: "Result: %.4f\nTime: %.3f seconds\nIterations: 1,000,000", sum, elapsed)
                statusMessage = "RUM action 'heavy_computation' tracked — check Datadog RUM Explorer"
            }
        }
    }
}
