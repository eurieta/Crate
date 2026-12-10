import SwiftUI
import SwiftData

struct AddMusicView: View
{
    // Gives this view access to the SwiftData database
    @Environment(\.modelContext) private var modelContext

    // These variables store what the user types or selects
    @State private var title = ""
    @State private var artist = ""
    @State private var itemType = "Album"
    @State private var genre = "Hip-Hop"
    @State private var releaseYear = ""
    @State private var rating = 0
    @State private var review = ""

    // Controls the message displayed after saving
    @State private var showAlert = false
    @State private var alertTitle = ""
    @State private var alertMessage = ""
    
    // Creates the mood classifier
    @State private var moodClassifier = MoodClassifier()
    
    // Alert after saving
    @State private var showingAlert = false

    // Available music genres
    let genres = [
        "Hip-Hop", "R&B", "Pop", "Rock",
        "Jazz", "Electronic", "Country", "Other"
    ]

    var body: some View
    {
        NavigationStack
        {
            Form
            {
                // Basic music information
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
                            Text(genre)
                        }
                    }
                    TextField("Release Year", text: $releaseYear)
                        .keyboardType(.numberPad)
                }
                // User's personal rating
                Section("Rating") {
                    HStack {
                        ForEach(1...5, id: \.self) { number in
                            Button {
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

                // User's written review
                Section("Review")
                {
                    TextEditor(text: $review)
                        .frame(height: 100)
                    
                    Button("Analyze Review")
                    {
                        moodClassifier.predict(review)
                    }
                    .disabled(review.isEmpty)
                    
                    // Display the model's prediction
                    if !moodClassifier.prediction.isEmpty
                    {
                        Text("Predicted Mood: \(moodClassifier.prediction)")
                            .font(.headline)
                            .foregroundStyle(.secondary)
                    }
                }

                // Button that saves the music entry
                Section
                {
                    Button("Add to Collection")
                    {
                        saveMusic()
                    }
                    .disabled(title.isEmpty || artist.isEmpty)
                }
            }
            .navigationTitle("Add Music")

            // Displays a success or error message
            .alert(alertTitle, isPresented: $showAlert)
            {
                Button("OK", role: .cancel)
                {
                }
            } message:
            {
                Text(alertMessage)
            }
        }
    }

    // Creates a MusicItem and saves it to SwiftData
    private func saveMusic()
    {
        let newMusic = MusicItem(
            title: title,
            artist: artist,
            itemType: itemType,
            genre: genre,
            releaseYear: Int(releaseYear),
            rating: rating,
            review: review,
            mood: moodClassifier.prediction
        )

        // Add the new entry to the database
        modelContext.insert(newMusic)

        do
        {
            try modelContext.save()

            alertTitle = "Music Added"
            alertMessage = "Your music has been added to your collection."
            showAlert = true

            // Clear the form after saving
            title = ""
            artist = ""
            itemType = "Album"
            genre = "Hip-Hop"
            releaseYear = ""
            rating = 0
            review = ""
            
            moodClassifier.prediction = ""
            moodClassifier.confidence = 0
            
            showingAlert = true

        } catch
        {
            alertTitle = "Error"
            alertMessage = "Your music could not be saved."
            showAlert = true
        }
    }
}
