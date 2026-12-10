
import SwiftUI
import SwiftData

struct InsightsView: View
{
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
                    // Collection statistics
                    Text("Your Collection")
                        .font(.title2)
                        .bold()

                    Text("Albums: \(musicItems.filter { $0.itemType == "Album" }.count)")
                    Text("Songs: \(musicItems.filter { $0.itemType == "Song" }.count)")
                    Text("Favorites: \(musicItems.filter { $0.isFavorite }.count)")

                    // Calculate average rating
                    let ratedItems = musicItems.filter { $0.rating > 0 }

                    let averageRating = ratedItems.isEmpty ? 0 :
                        Double(ratedItems.reduce(0) { $0 + $1.rating }) /
                        Double(ratedItems.count)

                    Text("Average Rating: \(String(format: "%.1f", averageRating)) / 5")

                    Divider()

                    // Most common genre
                    Text("Top Genre")
                        .font(.title2)
                        .bold()

                    let genreCounts = Dictionary(grouping: musicItems, by: { $0.genre })
                    let topGenre = genreCounts.max { $0.value.count < $1.value.count }?.key ?? "None"

                    Text(topGenre)
                        .foregroundStyle(.purple)

                    Divider()

                    // CoreML mood breakdown
                    Text("AI Mood Insights")
                        .font(.title2)
                        .bold()

                    let analyzedItems = musicItems.filter { !$0.mood.isEmpty }
                    let moodCounts = Dictionary(grouping: analyzedItems, by: { $0.mood })

                    if moodCounts.isEmpty
                    {
                        Text("No mood analysis available yet.")
                            .foregroundStyle(.secondary)

                    } else
                    {
                        ForEach(moodCounts.keys.sorted(), id: \.self) { mood in
                            HStack
                            {
                                Text(mood)

                                Spacer()

                                Text("\(moodCounts[mood]?.count ?? 0)")
                                    .foregroundStyle(.purple)
                            }
                        }

                        Text("\(analyzedItems.count) reviews analyzed")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
                .padding()
            }
            .navigationTitle("Insights")
        }
    }
}
