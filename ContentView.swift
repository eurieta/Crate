//
//  ContentView.swift
//  Crate
//
//  Created by Esteban Urieta on 12/9/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView
        {
            NavigationStack
            {
                Home()
            }
            .tabItem
            {
                Label("Home", systemImage: "house.fill")
            }
            
            NavigationStack
            {
                CollectionView()
            }
            .tabItem
            {
                Label("Library", systemImage: "square.grid.2x2.fill")
            }
            
            NavigationStack
            {
                AddMusicView()
            }
            .tabItem
            {
                Label("Add", systemImage: "plus.circle.fill")
            }
            
            NavigationStack
            {
                InsightsView()
            }
            .tabItem
            {
                Label("Insights", systemImage: "chart.bar.fill")
            }
            
            NavigationStack
            {
                ProfileView()
            }
            .tabItem {
                Label("Profile", systemImage: "person.fill")
            }
        }
        .tint(Color(red: 0.655, green: 0.545, blue: 0.980))
        .preferredColorScheme(.dark)
    }
}

// Temp screen layout
struct PlaceholderScreen: View
{
    let title: String
    let subtitle: String
        let icon: String
        var body: some View
    {
            ZStack
        {
                Color(red: 0.09, green: 0.09, blue: 0.12)
                    .ignoresSafeArea()
                VStack(spacing: 16) {
                    Image(systemName: icon)
                        .font(.system(size: 45))
                        .foregroundStyle(
                            Color(red: 0.655, green: 0.545, blue: 0.980)
                        )
                    Text(title)
                        .font(.title2)
                        .fontWeight(.bold)

                    Text(subtitle)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                }
                .padding()
            }
        }
    }

#Preview {
    ContentView()
}
