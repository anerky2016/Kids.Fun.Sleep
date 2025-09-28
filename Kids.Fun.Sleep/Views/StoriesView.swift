import SwiftUI

struct StoriesView: View {
    @EnvironmentObject var audioManager: AudioManager
    @EnvironmentObject var sessionManager: SessionManager
    @Environment(\.colorScheme) var colorScheme
    @StateObject private var contentData = ContentData()
    
    @State private var selectedCategory: SleepStory.StoryCategory? = nil
    @State private var selectedNarrator: String? = nil
    @State private var searchText = ""
    
    var filteredStories: [SleepStory] {
        var stories = contentData.sleepStories
        
        if let category = selectedCategory {
            stories = stories.filter { $0.category == category }
        }
        
        if let narrator = selectedNarrator {
            stories = stories.filter { $0.narrator == narrator }
        }
        
        if !searchText.isEmpty {
            stories = stories.filter { 
                $0.title.localizedCaseInsensitiveContains(searchText) ||
                $0.description.localizedCaseInsensitiveContains(searchText) ||
                $0.narrator.localizedCaseInsensitiveContains(searchText)
            }
        }
        
        return stories
    }
    
    var availableNarrators: [String] {
        Array(Set(contentData.sleepStories.map { $0.narrator })).sorted()
    }
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Search Bar
                SearchBar(text: $searchText)
                    .padding(.horizontal)
                    .padding(.top, 8)
                
                // Filters
                VStack(spacing: 12) {
                    // Category Filter
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 12) {
                            CategoryChip(
                                title: "All Categories",
                                isSelected: selectedCategory == nil
                            ) {
                                selectedCategory = nil
                            }
                            
                            ForEach(SleepStory.StoryCategory.allCases, id: \.self) { category in
                                CategoryChip(
                                    title: category.rawValue,
                                    isSelected: selectedCategory == category
                                ) {
                                    selectedCategory = category
                                }
                            }
                        }
                        .padding(.horizontal)
                    }
                    
                    // Narrator Filter
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 12) {
                            CategoryChip(
                                title: "All Narrators",
                                isSelected: selectedNarrator == nil
                            ) {
                                selectedNarrator = nil
                            }
                            
                            ForEach(availableNarrators, id: \.self) { narrator in
                                CategoryChip(
                                    title: narrator,
                                    isSelected: selectedNarrator == narrator
                                ) {
                                    selectedNarrator = narrator
                                }
                            }
                        }
                        .padding(.horizontal)
                    }
                }
                .padding(.vertical, 8)
                
                // Stories List
                ScrollView {
                    LazyVStack(spacing: 16) {
                        ForEach(filteredStories, id: \.id) { story in
                            StoryDetailCard(story: story)
                        }
                    }
                    .padding()
                }
            }
            .navigationTitle("Pride Stories")
            .background(
                colorScheme == .dark ? 
                    AnyView(AnimatedRainbowBackground()) :
                    AnyView(
                        LinearGradient(
                            colors: [Color(hex: "#FFFFFF"), Color(hex: "#F7F5F9")],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
            )
        }
    }
}

struct StoryDetailCard: View {
    let story: SleepStory
    @EnvironmentObject var audioManager: AudioManager
    @EnvironmentObject var sessionManager: SessionManager
    @Environment(\.colorScheme) var colorScheme
    
    var body: some View {
        Button(action: {
            playStory(story)
        }) {
            VStack(alignment: .leading, spacing: 12) {
                // Header with icon and category
                HStack {
                    Image(systemName: "book.fill")
                        .font(.title)
                        .foregroundStyle(
                            LinearGradient(
                                colors: getElegantCategoryColors(story.category),
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                    
                    Spacer()
                    
                    Text(story.category.rawValue)
                        .font(.caption)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(
                            RoundedRectangle(cornerRadius: 8)
                                .fill(
                                    LinearGradient(
                                        colors: getElegantCategoryColors(story.category).map { $0.opacity(0.2) },
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    )
                                )
                        )
                        .foregroundColor(colorScheme == .dark ? .white : Color(hex: "#222222"))
                }
                
                // Title and Description
                VStack(alignment: .leading, spacing: 8) {
                    Text(story.title)
                        .font(.headline)
                        .fontWeight(.semibold)
                        .multilineTextAlignment(.leading)
                    
                    Text(story.description)
                        .font(.subheadline)
                        .foregroundColor(colorScheme == .dark ? .secondary : Color(hex: "#808080"))
                        .multilineTextAlignment(.leading)
                }
                
                // Narrator and Duration
                HStack {
                    HStack(spacing: 4) {
                        Image(systemName: "person.circle.fill")
                            .font(.caption)
                            .foregroundColor(colorScheme == .dark ? .secondary : Color(hex: "#808080"))
                        
                        Text(story.narrator)
                            .font(.caption)
                            .foregroundColor(colorScheme == .dark ? .secondary : Color(hex: "#808080"))
                    }
                    
                    Spacer()
                    
                    HStack(spacing: 4) {
                        Image(systemName: "clock.fill")
                            .font(.caption)
                            .foregroundColor(colorScheme == .dark ? .secondary : Color(hex: "#808080"))
                        
                        Text(formatDuration(story.duration))
                            .font(.caption)
                            .foregroundColor(colorScheme == .dark ? .secondary : Color(hex: "#808080"))
                    }
                }
                
                // Play Button
                HStack {
                    Image(systemName: audioManager.isPlaying ? "pause.circle.fill" : "play.circle.fill")
                        .font(.title2)
                        .foregroundStyle(
                            LinearGradient(
                                colors: getElegantCategoryColors(story.category),
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                    
                    Text(audioManager.isPlaying ? "Playing" : "Start Pride Story")
                        .font(.subheadline)
                        .fontWeight(.medium)
                    
                    Spacer()
                }
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(colorScheme == .dark ? Color.clear : Color.white)
                    .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(
                                LinearGradient(
                                    colors: getElegantCategoryColors(story.category).map { $0.opacity(0.4) },
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                ),
                                lineWidth: 1
                            )
                    )
            )
            .shadow(
                color: colorScheme == .dark ? .black.opacity(0.05) : Color(hex: "#E0E0E0"),
                radius: 2, x: 0, y: 1
            )
        }
        .buttonStyle(PlainButtonStyle())
    }
    
    private func playStory(_ story: SleepStory) {
        let session = sessionManager.startSession(.story(story))
        audioManager.play(.story(story))
        
        // End session when audio stops
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            if !audioManager.isPlaying {
                sessionManager.endSession(session)
            }
        }
    }
    
    private func formatDuration(_ duration: TimeInterval) -> String {
        let minutes = Int(duration) / 60
        return "\(minutes) min"
    }
    
    private func getElegantCategoryColors(_ category: SleepStory.StoryCategory) -> [Color] {
        switch category {
        case .cozy:
            return [
                Color(red: 0.9, green: 0.6, blue: 0.7), // Warm coral
                Color(red: 0.9, green: 0.7, blue: 0.8)  // Dusty rose
            ]
        case .nature:
            return [
                Color(red: 0.6, green: 0.8, blue: 0.8), // Soft teal
                Color(red: 0.9, green: 0.8, blue: 0.6)  // Champagne gold
            ]
        case .fantasy:
            return [
                Color(red: 0.8, green: 0.7, blue: 0.9), // Muted lavender
                Color(red: 0.6, green: 0.8, blue: 0.8)  // Soft teal
            ]
        case .scifi:
            return [
                Color(red: 0.9, green: 0.8, blue: 0.6), // Champagne gold
                Color(red: 0.9, green: 0.6, blue: 0.7)  // Warm coral
            ]
        }
    }
}

#Preview {
    StoriesView()
        .environmentObject(AudioManager())
        .environmentObject(SessionManager())
}
