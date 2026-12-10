
import SwiftUI
import SwiftData

struct ProfileView: View {

    // Get all saved music entries
    @Query private var musicItems: [MusicItem]
    var body: some View
    {
        NavigationStack
        {
            ScrollView
            {
                VStack(alignment: .leading, spacing: 20)
                {
                    // Profile heading
                    Image(systemName: "person.crop.circle.fill")
                        .font(.system(size: 80))
                        .foregroundStyle(.purple)
                        .frame(maxWidth: .infinity)

                    Text("My Profile")
                        .font(.largeTitle)
                        .bold()

                    Divider()

                    // Collection statistics
                    Text("Collection Overview")
                        .font(.title2)
                        .bold()

                    Text("Total Music: \(musicItems.count)")

                    Text("Albums: \(musicItems.filter { $0.itemType == "Album" }.count)")

                    Text("Songs: \(musicItems.filter { $0.itemType == "Song" }.count)")

                    Text("Favorites: \(musicItems.filter { $0.isFavorite }.count)")

                    Divider()

                    // About the app
                    Text("About Crate")
                        .font(.title2)
                        .bold()

                    Text("Crate is your personal music collection. Save albums and songs, rate your favorites, write reviews, and use AI to discover the moods behind your music.")

                        .foregroundStyle(.secondary)
                }
                .padding()
            }
            .navigationTitle("Profile")
        }
    }
}
