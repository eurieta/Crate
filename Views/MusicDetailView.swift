import SwiftUI
import SwiftData

struct MusicDetailView: View
{
    // Access to the database and navigation
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    // The music entry selected from the collection
    let music: MusicItem

    // Controls the edit screen and delete confirmation
    @State private var showEditSheet = false
    @State private var showDeleteAlert = false

    var body: some View
    {
        ScrollView
        {
            VStack(alignment: .leading)
            {
                // Display the generated artwork
                AlbumArtworkView(
                    title: music.title,
                    genre: music.genre
                )
                .frame(height: 250)

                // Display the music information
                Text(music.title)
                    .font(.largeTitle)
                    .bold()

                Text(music.artist)
                    .font(.title3)
                    .foregroundStyle(.secondary)

                Text("\(music.itemType) • \(music.genre)")
                    .foregroundStyle(.purple)

                Divider()

                // Display release information
                Text("Release Year: \(music.releaseYear.map(String.init) ?? "Unknown")")
                Text("Date Added: \(music.dateAdded.formatted(date: .abbreviated, time: .omitted))")

                Divider()

                // Display the user's rating
                Text("Your Rating")
                    .font(.headline)

                HStack
                {
                    ForEach(1...5, id: \.self) { number in
                        Image(systemName:
                            number <= music.rating ? "star.fill" : "star"
                        )
                        .foregroundStyle(.purple)
                    }
                }

                Divider()
                // Display the user's review
                Text("Your Review")
                    .font(.headline)
                Text(music.review.isEmpty ? "No review written yet." : music.review)
                Divider()
                
                // CoreML Mood Prediction
                if !music.mood.isEmpty
                {
                    VStack(alignment: .leading, spacing: 10)
                    {
                        Text("AI Mood Analysis")
                            .font(.headline)
                        HStack
                        {
                            Image(systemName: "brain.head.profile")
                                .foregroundStyle(.purple)
                            Text(music.mood)
                                .font(.title3)
                                .foregroundStyle(.purple)
                        }
                        Text("This mood was predicted by analyzing your review.")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
                Divider()
                // Favorite button
                Button
                {
                    music.isFavorite.toggle()
                } label:
                {
                    Label(
                        music.isFavorite ? "Remove Favorite" : "Add to Favorites",
                        systemImage: "heart.fill"
                    )
                }
                .tint(.purple)
            }
            .padding()
        }
        .navigationTitle("Music Details")
        .navigationBarTitleDisplayMode(.inline)

        // Edit and delete buttons in the navigation bar
        .toolbar
        {
            ToolbarItemGroup(placement: .topBarTrailing) {
                Button
                {
                    showEditSheet = true
                } label:
                {
                    Image(systemName: "pencil")
                }

                Button
                {
                    showDeleteAlert = true
                } label:
                {
                    Image(systemName: "trash")
                }
                .tint(.red)
            }
        }

        // Opens the editing form
        .sheet(isPresented: $showEditSheet)
        {
            EditMusicView(music: music)
        }

        // Asks the user to confirm before deleting
        .confirmationDialog(
            "Delete this music entry?",
            isPresented: $showDeleteAlert
        ) {
            Button("Delete", role: .destructive)
            {
                deleteMusic()
            }
        }
    }

    // Removes the selected entry from SwiftData
    private func deleteMusic()
    {
        modelContext.delete(music)
        dismiss()
    }
}
