import SwiftUI
import FirebasePerformance

struct NetworkTestView: View {
    @State private var statusMessage = "Tap to make a network request"
    @State private var responseData = ""
    @State private var isLoading = false

    var body: some View {
        VStack(spacing: 20) {
            Text(statusMessage)
                .font(.subheadline)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)

            if isLoading {
                ProgressView()
            }

            Button(action: makeNetworkRequest) {
                Label("Fetch JSON", systemImage: "arrow.down.circle")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .tint(.purple)
            .disabled(isLoading)

            if !responseData.isEmpty {
                ScrollView {
                    Text(responseData)
                        .font(.caption)
                        .monospaced()
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(8)
                }
            }

            Spacer()
        }
        .padding(24)
        .navigationTitle("Network Request")
    }

    private func makeNetworkRequest() {
        isLoading = true
        statusMessage = "Fetching..."

        guard let url = URL(string: "https://jsonplaceholder.typicode.com/posts/1") else { return }

        let task = URLSession.shared.dataTask(with: url) { data, response, error in
            DispatchQueue.main.async {
                isLoading = false

                if let error = error {
                    statusMessage = "Error: \(error.localizedDescription)"
                    return
                }

                guard let data = data,
                      let jsonString = String(data: data, encoding: .utf8) else {
                    statusMessage = "No data received"
                    return
                }

                responseData = jsonString
                statusMessage = "Request complete — check Performance tab in Firebase Console"
            }
        }
        task.resume()
    }
}
