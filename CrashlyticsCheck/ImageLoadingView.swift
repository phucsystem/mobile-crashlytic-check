import SwiftUI
import DatadogRUM

struct ImageLoadingView: View {
    @State private var statusMessage = "Tap to load images and measure performance"
    @State private var loadedImages: [UIImage] = []
    @State private var isLoading = false

    private let imageURLs = [
        "https://picsum.photos/id/10/400/300",
        "https://picsum.photos/id/20/400/300",
        "https://picsum.photos/id/30/400/300",
        "https://picsum.photos/id/40/400/300"
    ]

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                Text(statusMessage)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)

                if isLoading {
                    ProgressView()
                }

                Button(action: loadImages) {
                    Label("Load 4 Images", systemImage: "photo.stack")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .tint(.cyan)
                .disabled(isLoading)

                ForEach(Array(loadedImages.enumerated()), id: \.offset) { index, image in
                    Image(uiImage: image)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .cornerRadius(12)
                        .shadow(radius: 4)
                }
            }
            .padding(24)
        }
        .navigationTitle("Image Loading")
    }

    private func loadImages() {
        isLoading = true
        loadedImages = []
        statusMessage = "Loading images..."

        RUMMonitor.shared().startAction(
            type: .custom,
            name: "image_batch_load",
            attributes: ["image_count": String(imageURLs.count)]
        )

        let group = DispatchGroup()
        var images: [Int: UIImage] = [:]

        for (index, urlString) in imageURLs.enumerated() {
            guard let url = URL(string: urlString) else { continue }
            group.enter()

            URLSession.shared.dataTask(with: url) { data, _, _ in
                if let data = data, let image = UIImage(data: data) {
                    images[index] = image
                }
                group.leave()
            }.resume()
        }

        group.notify(queue: .main) {
            RUMMonitor.shared().stopAction(
                type: .custom,
                name: "image_batch_load",
                attributes: ["loaded_count": String(images.count)]
            )
            isLoading = false
            loadedImages = (0..<imageURLs.count).compactMap { images[$0] }
            statusMessage = "Loaded \(loadedImages.count) images — RUM action tracked in Datadog"
        }
    }
}
