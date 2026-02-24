import SwiftUI

/// - Parameters:
///   - url: The URL of the image to load.
///   - maxWidth: Optional maximum width to constrain the image frame.
///   - loadingText: Text to display while the image is loading.
public struct RemoteAsyncImage: View {
    private let url: URL?
    private let maxWidth: CGFloat?
    private let loadingText: String
    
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
                        if !loadingText.isEmpty {
                            Text(loadingText)
                                .font(.system(size: 12))
                                .foregroundColor(.white)
                        }
                        
                    }
                }.frame(maxWidth: maxWidth)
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
