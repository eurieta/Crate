
import SwiftUI
import SwiftData

struct Home: View {

    // Get all music entries from SwiftData, newest first
    @Query(sort: \MusicItem.dateAdded, order: .reverse)
    private var musicItems: [MusicItem]

    // Find all entries marked as favorites
    var favorites: [MusicItem]
    {
        musicItems.filter { $0.isFavorite }
    }

    // Get the four most recently added entries
    var recentMusic: [MusicItem]
    {
        Array(musicItems.prefix(4))
    }

    var body: some View
    {
        ScrollView
        {
            VStack(alignment: .leading)
            {
                // Welcome heading
                Text("Welcome to Crate")
                    .font(.largeTitle)
                    .bold()

                Text("Your personal music collection")
                    .foregroundStyle(.secondary)

                // Collection statistics
                HStack
                {
                    StatCard(
                        title: "Collection",
                        number: musicItems.count
                    )

                    StatCard(
                        title: "Favorites",
                        number: favorites.count
                    )
                }

                // Recently added music
                Text("Recently Added")
                    .font(.title2)
                    .bold()

                if recentMusic.isEmpty
                {
                    Text("You haven't added any music yet.")
                        .foregroundStyle(.secondary)
                } else
                {
                    ForEach(recentMusic) { music in
                        NavigationLink
                        {
                            MusicDetailView(music: music)
                        } label:
                        {
                            HStack
                            {
                                AlbumArtworkView(
                                    title: music.title,
                                    genre: music.genre
                                )
                                .frame(width: 70, height: 70)

                                VStack(alignment: .leading)
                                {
                                    Text(music.title)
                                        .font(.headline)
                                        .foregroundStyle(.primary)

                                    Text(music.artist)
                                        .foregroundStyle(.secondary)
                                }
                                Spacer()

                                Image(systemName: "chevron.right")
                                    .foregroundStyle(.secondary)
                            }
                            .padding()
                        }
                    }
                }

                // Favorite music
                Text("Your Favorites")
                    .font(.title2)
                    .bold()

                if favorites.isEmpty
                {
                    Text("You haven't added any favorites yet.")
                        .foregroundStyle(.secondary)
                } else
                {
                    ForEach(favorites) { music in
                        NavigationLink
                        {
                            MusicDetailView(music: music)
                        } label:
                        {
                            HStack
                            {
                                AlbumArtworkView(
                                    title: music.title,
                                    genre: music.genre
                                )
                                .frame(width: 70, height: 70)

                                VStack(alignment: .leading) {
                                    Text(music.title)
                                        .foregroundStyle(.primary)

                                    Text(music.artist)
                                        .foregroundStyle(.secondary)
                                }

                                Spacer()

                                Image(systemName: "heart.fill")
                                    .foregroundStyle(.purple)
                            }
                            .padding()
                        }
                    }
                }
            }
            .padding()
        }
        .navigationTitle("Home")
    }
}

// A reusable card for displaying collection statistics
struct StatCard: View {
    let title: String
    let number: Int

    var body: some View {
        VStack {
            Text("\(number)")
                .font(.largeTitle)
                .bold()

            Text(title)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color.gray.opacity(0.15))
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}
