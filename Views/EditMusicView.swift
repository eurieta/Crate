import SwiftUI
import SwiftData

struct EditMusicView: View
{
    // Access to SwiftData and the ability to close the screen
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    // The music entry being edited
    let music: MusicItem

    // Temporary values for the editing form
    @State private var title: String
    @State private var artist: String
    @State private var itemType: String
    @State private var genre: String
    @State private var releaseYear: String
    @State private var rating: Int
    @State private var review: String

    let genres = [
        "Hip-Hop", "R&B", "Pop", "Rock",
        "Jazz", "Electronic", "Country", "Other"
    ]

    // Load the existing music information into the form
    init(music: MusicItem)
    {
        self.music = music

        _title = State(initialValue: music.title)
        _artist = State(initialValue: music.artist)
        _itemType = State(initialValue: music.itemType)
        _genre = State(initialValue: music.genre)
        _releaseYear = State(
            initialValue: music.releaseYear.map { String($0) } ?? ""
        )
        _rating = State(initialValue: music.rating)
        _review = State(initialValue: music.review)
    }

    var body: some View
    {
        NavigationStack
        {
            Form
            {
                // Edit basic information
                Section("Music Information")
                {
                    TextField("Title", text: $title)
                    TextField("Artist", text: $artist)

                    Picker("Type", selection: $itemType)
                    {
                        Text("Album").tag("Album")
                        Text("Song").tag("Song")
                    }

                    Picker("Genre", selection: $genre)
                    {
                        ForEach(genres, id: \.self) { genre in
                            Text(genre).tag(genre)
                        }
                    }

                    TextField("Release Year", text: $releaseYear)
                        .keyboardType(.numberPad)
                }

                // Edit the rating
                Section("Rating")
                {
                    HStack
                    {
                        ForEach(1...5, id: \.self) { number in
                            Button
                            {
                                rating = number
                            } label:
                            {
                                Image(systemName:
                                    number <= rating ? "star.fill" : "star"
                                )
                                .foregroundStyle(.purple)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }

                // Edit the review
                Section("Review")
                {
                    TextEditor(text: $review)
                        .frame(height: 100)
                }
            }
            .navigationTitle("Edit Music")
            .navigationBarTitleDisplayMode(.inline)

            // Cancel or save the changes
            .toolbar
            {
                ToolbarItem(placement: .cancellationAction)
                {
                    Button("Cancel")
                    {
                        dismiss()
                    }
                }

                ToolbarItem(placement: .confirmationAction)
                {
                    Button("Save") {
                        saveChanges()
                    }
                    .disabled(title.isEmpty || artist.isEmpty)
                }
            }
        }
    }

    // Update the existing music entry
    private func saveChanges()
    {
        music.title = title
        music.artist = artist
        music.itemType = itemType
        music.genre = genre
        music.releaseYear = Int(releaseYear)
        music.rating = rating
        music.review = review

        // Save changes and close the editing screen
        do {
            try modelContext.save()
            dismiss()
        } catch {
            print("Error saving changes: \(error)")
        }
    }
}
