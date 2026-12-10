
import SwiftUI

struct AlbumArtworkView: View
{
    // Information passed into the artwork view
    let title: String
    let genre: String

    // Choose a color based on the music genre
    private var artworkColor: Color
    {
        switch genre
        {
        case "Hip-Hop":
            return .purple
        case "R&B":
            return .pink
        case "Pop":
            return .blue
        case "Rock":
            return .red
        case "Jazz":
            return .orange
        case "Electronic":
            return .cyan
        case "Country":
            return .brown
        default:
            return .gray
        }
    }

    var body: some View
    {
        ZStack {
            // Background gradient
            LinearGradient(
                colors: [artworkColor, .black],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            // Waveform icon in the center
            Image(systemName: "waveform")
                .font(.system(size: 50))
                .foregroundStyle(.white)

            // Album title and genre at the bottom
            VStack
            {
                Spacer()

                Text(title)
                    .font(title.count > 20 ? .caption : .headline)
                    .foregroundStyle(.white)
                    .lineLimit(2)
                    .minimumScaleFactor(0.8)
                    .multilineTextAlignment(.center)

                Text(genre.uppercased())
                    .font(.caption)
                    .foregroundStyle(.white)
            }
            .padding()
        }
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}
