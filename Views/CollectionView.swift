import SwiftUI
import SwiftData

struct CollectionView: View
{
    // Automatically retrieves music entries from SwiftData
    @Query(sort: \MusicItem.dateAdded, order: .reverse)
    private var musicItems: [MusicItem]

    // Stores the search text and selected genre
    @State private var searchText = ""
    @State private var selectedGenre = "All"

    // Available genre filters
    let genres = [
        "All", "Hip-Hop", "R&B", "Pop", "Rock",
        "Jazz", "Electronic", "Country", "Other"
    ]

    // Filters the collection based on search and genre
    var filteredMusic: [MusicItem] {
        musicItems.filter { music in

            // Check if the title or artist matches the search
            let matchesSearch =
                searchText.isEmpty ||
                music.title.localizedCaseInsensitiveContains(searchText) ||
                music.artist.localizedCaseInsensitiveContains(searchText)

            // Check if the selected genre matches
            let matchesGenre =
                selectedGenre == "All" || music.genre == selectedGenre

            return matchesSearch && matchesGenre
        }
    }

    var body: some View
    {
        NavigationStack
        {
            ScrollView
            {
                VStack(alignment: .leading)
                {
                    // Collection count
                    Text("My Collection")
                        .font(.largeTitle)
                        .bold()

                    Text("\(musicItems.count) items")
                        .foregroundStyle(.secondary)

                    // Genre filter buttons
                    ScrollView(.horizontal, showsIndicators: false)
                    {
                        HStack {
                            ForEach(genres, id: \.self) { genre in
                                Button(genre) {
                                    selectedGenre = genre
                                }
                                .buttonStyle(.bordered)
                                .tint(selectedGenre == genre ? .purple : .gray)
                            }
                        }
                    }

                    // Display filtered music entries
                    if filteredMusic.isEmpty
                    {
                        ContentUnavailableView(
                            "No Music Found",
                            systemImage: "music.note",
                            description: Text(
                                "Try adding music or changing your filters."
                            )
                        )
                    } else
                    {
                        LazyVGrid(
                            columns: [
                                GridItem(.flexible()),
                                GridItem(.flexible())
                            ]
                        ) {
                            ForEach(filteredMusic) { music in

                                // Opens the details for the selected entry
                                NavigationLink
                                {
                                    MusicDetailView(music: music)
                                } label:
                                {
                                    MusicCardView(music: music)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }
                }
                .padding()
            }
            .navigationTitle("Library")
            .searchable(text: $searchText, prompt: "Search music")
        }
    }
}

// Displays a single album or song in the collection
struct MusicCardView: View
{
    let music: MusicItem
    var body: some View
    {
        VStack(alignment: .leading)
        {
            // Generated artwork
            AlbumArtworkView(
                title: music.title,
                genre: music.genre
            )
            .frame(height: 150)

            // Music title and artist
            Text(music.title)
                .font(.headline)
                .foregroundStyle(.primary)

            Text(music.artist)
                .font(.caption)
                .foregroundStyle(.secondary)

            // Show a heart if the entry is a favorite
            if music.isFavorite {
                Image(systemName: "heart.fill")
                    .foregroundStyle(.purple)
            }
        }
    }
}
