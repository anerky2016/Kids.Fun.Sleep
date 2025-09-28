import SwiftUI

struct SoundsView: View {
    @EnvironmentObject var audioManager: AudioManager
    @EnvironmentObject var sessionManager: SessionManager
    @Environment(\.colorScheme) var colorScheme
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
            .navigationTitle("Rainbow Sounds")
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

struct SoundDetailCard: View {
    let sound: SleepSound
    @EnvironmentObject var audioManager: AudioManager
    @EnvironmentObject var sessionManager: SessionManager
    @Environment(\.colorScheme) var colorScheme
    
    var body: some View {
        Button(action: {
            playSound(sound)
        }) {
            VStack(alignment: .leading, spacing: 12) {
                // Icon and Category
                HStack {
                    Image(systemName: getSoundIcon(sound.category))
                        .font(.title)
                        .foregroundStyle(
                            LinearGradient(
                                colors: getElegantCategoryColors(sound.category),
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                    
                    Spacer()
                    
                    Text(sound.category.rawValue)
                        .font(.caption)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(
                            RoundedRectangle(cornerRadius: 8)
                                .fill(
                                    LinearGradient(
                                        colors: getElegantCategoryColors(sound.category).map { $0.opacity(0.2) },
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    )
                                )
                        )
                        .foregroundColor(colorScheme == .dark ? .primary : Color(hex: "#222222"))
                }
                
                // Title and Description
                VStack(alignment: .leading, spacing: 4) {
                    Text(sound.name)
                        .font(.headline)
                        .fontWeight(.semibold)
                        .multilineTextAlignment(.leading)
                    
                    Text(sound.description)
                        .font(.caption)
                        .foregroundColor(colorScheme == .dark ? .secondary : Color(hex: "#808080"))
                        .multilineTextAlignment(.leading)
                }
                
                // Play Button
                HStack {
                    Image(systemName: audioManager.isPlaying ? "pause.circle.fill" : "play.circle.fill")
                        .font(.title2)
                        .foregroundStyle(
                            LinearGradient(
                                colors: getElegantCategoryColors(sound.category),
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                    
                    Text(audioManager.isPlaying ? "Playing" : "Play")
                        .font(.subheadline)
                        .fontWeight(.light)
                    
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
                                    colors: getElegantCategoryColors(sound.category).map { $0.opacity(0.4) },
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
    
    private func getCategoryColors(_ category: SleepSound.SoundCategory) -> [Color] {
        switch category {
        case .nature:
            return [.green, .yellow]
        case .ambient:
            return [.blue, .teal]
        case .noise:
            return [.purple, .pink]
        case .music:
            return [.orange, .red]
        }
    }
    
    private func getElegantCategoryColors(_ category: SleepSound.SoundCategory) -> [Color] {
        switch category {
        case .nature:
            return [
                Color(red: 0.6, green: 0.8, blue: 0.8), // Soft teal
                Color(red: 0.9, green: 0.8, blue: 0.6)  // Champagne gold
            ]
        case .ambient:
            return [
                Color(red: 0.8, green: 0.7, blue: 0.9), // Muted lavender
                Color(red: 0.6, green: 0.8, blue: 0.8)  // Soft teal
            ]
        case .noise:
            return [
                Color(red: 0.9, green: 0.6, blue: 0.7), // Warm coral
                Color(red: 0.9, green: 0.7, blue: 0.8)  // Dusty rose
            ]
        case .music:
            return [
                Color(red: 0.9, green: 0.8, blue: 0.6), // Champagne gold
                Color(red: 0.9, green: 0.6, blue: 0.7)  // Warm coral
            ]
        }
    }
}

struct CategoryChip: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    @Environment(\.colorScheme) var colorScheme
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.subheadline)
                .fontWeight(.light)
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(
                    RoundedRectangle(cornerRadius: 20)
                        .fill(colorScheme == .dark ? Color.clear : Color.white)
                        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 20))
                        .overlay(
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(
                                    isSelected ? getElegantCategoryGradient(title) : LinearGradient(colors: [.gray.opacity(0.3)], startPoint: .leading, endPoint: .trailing),
                                    lineWidth: isSelected ? 1.5 : 1
                                )
                        )
                        .shadow(
                            color: isSelected ? Color(red: 0.8, green: 0.7, blue: 0.9).opacity(0.2) : .clear,
                            radius: isSelected ? 4 : 0
                        )
                )
                .foregroundColor(isSelected ? (colorScheme == .dark ? .primary : Color(hex: "#222222")) : (colorScheme == .dark ? .secondary : Color(hex: "#808080")))
        }
        .buttonStyle(PlainButtonStyle())
    }
    
    private func getCategoryGradient(_ title: String) -> LinearGradient {
        switch title.lowercased() {
        case "all":
            return LinearGradient(
                colors: [.red, .orange, .yellow, .green, .blue, .purple],
                startPoint: .leading,
                endPoint: .trailing
            )
        case "nature":
            return LinearGradient(colors: [.green, .yellow], startPoint: .leading, endPoint: .trailing)
        case "ambient":
            return LinearGradient(colors: [.blue, .teal], startPoint: .leading, endPoint: .trailing)
        case "noise":
            return LinearGradient(colors: [.purple, .pink], startPoint: .leading, endPoint: .trailing)
        case "music":
            return LinearGradient(colors: [.orange, .red], startPoint: .leading, endPoint: .trailing)
        default:
            return LinearGradient(colors: [.blue], startPoint: .leading, endPoint: .trailing)
        }
    }
    
    private func getElegantCategoryGradient(_ title: String) -> LinearGradient {
        switch title.lowercased() {
        case "all":
            return LinearGradient(
                colors: [
                    Color(red: 0.8, green: 0.7, blue: 0.9), // Muted lavender
                    Color(red: 0.9, green: 0.6, blue: 0.7), // Warm coral
                    Color(red: 0.6, green: 0.8, blue: 0.8), // Soft teal
                    Color(red: 0.9, green: 0.8, blue: 0.6), // Champagne gold
                    Color(red: 0.9, green: 0.7, blue: 0.8)  // Dusty rose
                ],
                startPoint: .leading,
                endPoint: .trailing
            )
        case "nature":
            return LinearGradient(
                colors: [
                    Color(red: 0.6, green: 0.8, blue: 0.8), // Soft teal
                    Color(red: 0.9, green: 0.8, blue: 0.6)  // Champagne gold
                ],
                startPoint: .leading,
                endPoint: .trailing
            )
        case "ambient":
            return LinearGradient(
                colors: [
                    Color(red: 0.8, green: 0.7, blue: 0.9), // Muted lavender
                    Color(red: 0.6, green: 0.8, blue: 0.8)  // Soft teal
                ],
                startPoint: .leading,
                endPoint: .trailing
            )
        case "noise":
            return LinearGradient(
                colors: [
                    Color(red: 0.9, green: 0.6, blue: 0.7), // Warm coral
                    Color(red: 0.9, green: 0.7, blue: 0.8)  // Dusty rose
                ],
                startPoint: .leading,
                endPoint: .trailing
            )
        case "music":
            return LinearGradient(
                colors: [
                    Color(red: 0.9, green: 0.8, blue: 0.6), // Champagne gold
                    Color(red: 0.9, green: 0.6, blue: 0.7)  // Warm coral
                ],
                startPoint: .leading,
                endPoint: .trailing
            )
        default:
            return LinearGradient(
                colors: [Color(red: 0.8, green: 0.7, blue: 0.9)],
                startPoint: .leading,
                endPoint: .trailing
            )
        }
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
