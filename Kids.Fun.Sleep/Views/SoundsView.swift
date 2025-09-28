import SwiftUI

struct SoundsView: View {
    @EnvironmentObject var audioManager: AudioManager
    @EnvironmentObject var sessionManager: SessionManager
    @StateObject private var contentData = ContentData()
    
    @State private var selectedCategory: SleepSound.SoundCategory? = nil
    @State private var searchText = ""
    
    var filteredSounds: [SleepSound] {
        var sounds = contentData.sleepSounds
        
        if let category = selectedCategory {
            sounds = sounds.filter { $0.category == category }
        }
        
        if !searchText.isEmpty {
            sounds = sounds.filter { 
                $0.name.localizedCaseInsensitiveContains(searchText) ||
                $0.description.localizedCaseInsensitiveContains(searchText)
            }
        }
        
        return sounds
    }
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Search Bar
                SearchBar(text: $searchText)
                    .padding(.horizontal)
                    .padding(.top, 8)
                
                // Category Filter
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 12) {
                        CategoryChip(
                            title: "All",
                            isSelected: selectedCategory == nil
                        ) {
                            selectedCategory = nil
                        }
                        
                        ForEach(SleepSound.SoundCategory.allCases, id: \.self) { category in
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
                .padding(.vertical, 8)
                
                // Sounds Grid
                ScrollView {
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 2), spacing: 16) {
                        ForEach(filteredSounds, id: \.id) { sound in
                            SoundDetailCard(sound: sound)
                        }
                    }
                    .padding()
                }
            }
            .navigationTitle("Sleep Sounds")
            .background(Color(.systemGroupedBackground))
        }
    }
}

struct SoundDetailCard: View {
    let sound: SleepSound
    @EnvironmentObject var audioManager: AudioManager
    @EnvironmentObject var sessionManager: SessionManager
    
    var body: some View {
        Button(action: {
            playSound(sound)
        }) {
            VStack(alignment: .leading, spacing: 12) {
                // Icon and Category
                HStack {
                    Image(systemName: getSoundIcon(sound.category))
                        .font(.title)
                        .foregroundColor(.blue)
                    
                    Spacer()
                    
                    Text(sound.category.rawValue)
                        .font(.caption)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Color.blue.opacity(0.1))
                        .foregroundColor(.blue)
                        .cornerRadius(8)
                }
                
                // Title and Description
                VStack(alignment: .leading, spacing: 4) {
                    Text(sound.name)
                        .font(.headline)
                        .fontWeight(.semibold)
                        .multilineTextAlignment(.leading)
                    
                    Text(sound.description)
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.leading)
                }
                
                // Play Button
                HStack {
                    Image(systemName: audioManager.isPlaying ? "pause.circle.fill" : "play.circle.fill")
                        .font(.title2)
                        .foregroundColor(.blue)
                    
                    Text(audioManager.isPlaying ? "Playing" : "Play")
                        .font(.subheadline)
                        .fontWeight(.medium)
                    
                    Spacer()
                }
            }
            .padding()
            .background(Color(.systemBackground))
            .cornerRadius(16)
            .shadow(color: .black.opacity(0.05), radius: 2, x: 0, y: 1)
        }
        .buttonStyle(PlainButtonStyle())
    }
    
    private func playSound(_ sound: SleepSound) {
        let session = sessionManager.startSession(.sound(sound))
        audioManager.play(.sound(sound))
        
        // End session when audio stops
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            if !audioManager.isPlaying {
                sessionManager.endSession(session)
            }
        }
    }
    
    private func getSoundIcon(_ category: SleepSound.SoundCategory) -> String {
        switch category {
        case .nature:
            return "leaf.fill"
        case .ambient:
            return "flame.fill"
        case .noise:
            return "waveform"
        case .music:
            return "music.note"
        }
    }
}

struct CategoryChip: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.subheadline)
                .fontWeight(.medium)
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(isSelected ? Color.blue : Color(.systemBackground))
                .foregroundColor(isSelected ? .white : .primary)
                .cornerRadius(20)
        }
        .buttonStyle(PlainButtonStyle())
    }
}

struct SearchBar: View {
    @Binding var text: String
    
    var body: some View {
        HStack {
            Image(systemName: "magnifyingglass")
                .foregroundColor(.secondary)
            
            TextField("Search sounds...", text: $text)
                .textFieldStyle(PlainTextFieldStyle())
            
            if !text.isEmpty {
                Button(action: {
                    text = ""
                }) {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundColor(.secondary)
                }
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .background(Color(.systemBackground))
        .cornerRadius(10)
    }
}

#Preview {
    SoundsView()
        .environmentObject(AudioManager())
        .environmentObject(SessionManager())
}
