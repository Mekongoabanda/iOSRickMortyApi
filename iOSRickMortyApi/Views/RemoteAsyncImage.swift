import SwiftUI

/// A view that asynchronously loads and displays an image from a remote URL.
/// 
/// This view encapsulates the behavior of `AsyncImage`, providing loading, success,
/// failure, and unknown state handling with a consistent UI.
/// 
/// - Parameters:
///   - url: The URL of the image to load.
///   - maxWidth: Optional maximum width to constrain the image frame.
///   - loadingText: Text to display while the image is loading.
public struct RemoteAsyncImage: View {
    private let url: URL?
    private let maxWidth: CGFloat?
    private let loadingText: String
    
    /// Creates a new `RemoteAsyncImage` instance.
    /// - Parameters:
    ///   - url: The URL of the image to load.
    ///   - maxWidth: Optional maximum width to constrain the image frame. Defaults to `nil`.
    ///   - loadingText: Text to display while the image is loading. Defaults to `"Image loading..."`.
    public init(url: URL?, maxWidth: CGFloat? = nil, loadingText: String = "Image loading...") {
        self.url = url
        self.maxWidth = maxWidth
        self.loadingText = loadingText
    }
    
    public var body: some View {
        AsyncImage(url: url) { phase in
            switch phase {
            case .empty:
                ZStack {
                    Color(.darkGray)
                    HStack {
                        ProgressView()
                            .progressViewStyle(CircularProgressViewStyle(tint: .black))
                        Text(loadingText)
                            .font(.system(size: 12))
                            .foregroundColor(.white)
                    }
                }
            case .success(let image):
                image
                    .resizable()
                    .scaledToFill()
                    .frame(maxWidth: maxWidth)
                    .clipped()
            case .failure(_):
                Color.gray.opacity(0.2)
            @unknown default:
                EmptyView()
            }
        }
    }
}
