import SwiftUI
import FirebasePerformance

struct HeavyComputationView: View {
    @State private var statusMessage = "Tap to run a heavy computation with custom trace"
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

        let trace = Performance.startTrace(name: "heavy_computation")
        trace?.setValue("1000000", forAttribute: "iterations")

        DispatchQueue.global(qos: .userInitiated).async {
            let startTime = CFAbsoluteTimeGetCurrent()

            var sum: Double = 0
            for index in 1...1_000_000 {
                sum += sqrt(Double(index)) * sin(Double(index))
            }

            let elapsed = CFAbsoluteTimeGetCurrent() - startTime

            trace?.stop()

            DispatchQueue.main.async {
                isComputing = false
                result = String(format: "Result: %.4f\nTime: %.3f seconds\nIterations: 1,000,000", sum, elapsed)
                statusMessage = "Custom trace 'heavy_computation' sent — check Firebase Console"
            }
        }
    }
}
