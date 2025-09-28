import SwiftUI

struct MeditateView: View {
    @EnvironmentObject var audioManager: AudioManager
    @EnvironmentObject var sessionManager: SessionManager
    @Environment(\.colorScheme) var colorScheme
    @StateObject private var contentData = ContentData()
    
    @State private var selectedTheme: Meditation.MeditationTheme? = nil
    @State private var selectedDuration: TimeInterval? = nil
    @State private var searchText = ""
    
    var filteredMeditations: [Meditation] {
        var meditations = contentData.meditations
        
        if let theme = selectedTheme {
            meditations = meditations.filter { $0.theme == theme }
        }
        
        if let duration = selectedDuration {
            meditations = meditations.filter { $0.duration <= duration }
        }
        
        if !searchText.isEmpty {
            meditations = meditations.filter { 
                $0.title.localizedCaseInsensitiveContains(searchText) ||
                $0.description.localizedCaseInsensitiveContains(searchText)
            }
        }
        
        return meditations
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
                    // Theme Filter
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 12) {
                            CategoryChip(
                                title: "All Themes",
                                isSelected: selectedTheme == nil
                            ) {
                                selectedTheme = nil
                            }
                            
                            ForEach(Meditation.MeditationTheme.allCases, id: \.self) { theme in
                                CategoryChip(
                                    title: theme.rawValue,
                                    isSelected: selectedTheme == theme
                                ) {
                                    selectedTheme = theme
                                }
                            }
                        }
                        .padding(.horizontal)
                    }
                    
                    // Duration Filter
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 12) {
                            CategoryChip(
                                title: "All Durations",
                                isSelected: selectedDuration == nil
                            ) {
                                selectedDuration = nil
                            }
                            
                            CategoryChip(
                                title: "3 min or less",
                                isSelected: selectedDuration == 3 * 60
                            ) {
                                selectedDuration = 3 * 60
                            }
                            
                            CategoryChip(
                                title: "5 min or less",
                                isSelected: selectedDuration == 5 * 60
                            ) {
                                selectedDuration = 5 * 60
                            }
                            
                            CategoryChip(
                                title: "7 min or less",
                                isSelected: selectedDuration == 7 * 60
                            ) {
                                selectedDuration = 7 * 60
                            }
                        }
                        .padding(.horizontal)
                    }
                }
                .padding(.vertical, 8)
                
                // Meditations List
                ScrollView {
                    LazyVStack(spacing: 16) {
                        ForEach(filteredMeditations, id: \.id) { meditation in
                            MeditationDetailCard(meditation: meditation)
                        }
                    }
                    .padding()
                }
            }
            .navigationTitle("Authentic Self")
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

struct MeditationDetailCard: View {
    let meditation: Meditation
    @EnvironmentObject var audioManager: AudioManager
    @EnvironmentObject var sessionManager: SessionManager
    @Environment(\.colorScheme) var colorScheme
    
    var body: some View {
        Button(action: {
            playMeditation(meditation)
        }) {
            VStack(alignment: .leading, spacing: 12) {
                // Header with icon and theme
                HStack {
                    Image(systemName: getMeditationIcon(meditation.theme))
                        .font(.title)
                        .foregroundStyle(
                            LinearGradient(
                                colors: getElegantCategoryColors(meditation.theme),
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                    
                    Spacer()
                    
                    Text(meditation.theme.rawValue)
                        .font(.caption)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(
                            RoundedRectangle(cornerRadius: 8)
                                .fill(
                                    LinearGradient(
                                        colors: getElegantCategoryColors(meditation.theme).map { $0.opacity(0.2) },
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    )
                                )
                        )
                        .foregroundColor(colorScheme == .dark ? .white : Color(hex: "#222222"))
                }
                
                // Title and Description
                VStack(alignment: .leading, spacing: 8) {
                    Text(meditation.title)
                        .font(.headline)
                        .fontWeight(.semibold)
                        .multilineTextAlignment(.leading)
                    
                    Text(meditation.description)
                        .font(.subheadline)
                        .foregroundColor(colorScheme == .dark ? .secondary : Color(hex: "#808080"))
                        .multilineTextAlignment(.leading)
                }
                
                // Duration
                HStack {
                    HStack(spacing: 4) {
                        Image(systemName: "clock.fill")
                            .font(.caption)
                            .foregroundColor(colorScheme == .dark ? .secondary : Color(hex: "#808080"))
                        
                        Text(formatDuration(meditation.duration))
                            .font(.caption)
                            .foregroundColor(colorScheme == .dark ? .secondary : Color(hex: "#808080"))
                    }
                    
                    Spacer()
                }
                
                // Play Button
                HStack {
                    Image(systemName: audioManager.isPlaying ? "pause.circle.fill" : "play.circle.fill")
                        .font(.title2)
                        .foregroundStyle(
                            LinearGradient(
                                colors: getElegantCategoryColors(meditation.theme),
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                    
                    Text(audioManager.isPlaying ? "Playing" : "Start Authentic Self")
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
                                    colors: getElegantCategoryColors(meditation.theme).map { $0.opacity(0.4) },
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
    
    private func playMeditation(_ meditation: Meditation) {
        let session = sessionManager.startSession(.meditation(meditation))
        audioManager.play(.meditation(meditation))
        
        // End session when audio stops
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            if !audioManager.isPlaying {
                sessionManager.endSession(session)
            }
        }
    }
    
    private func getMeditationIcon(_ theme: Meditation.MeditationTheme) -> String {
        switch theme {
        case .breathing:
            return "lungs.fill"
        case .bodyScan:
            return "figure.walk"
        case .gratitude:
            return "heart.fill"
        case .relaxation:
            return "leaf.fill"
        }
    }
    
    private func formatDuration(_ duration: TimeInterval) -> String {
        let minutes = Int(duration) / 60
        return "\(minutes) min"
    }
    
    private func getElegantCategoryColors(_ theme: Meditation.MeditationTheme) -> [Color] {
        switch theme {
        case .breathing:
            return [
                Color(red: 0.6, green: 0.8, blue: 0.8), // Soft teal
                Color(red: 0.9, green: 0.8, blue: 0.6)  // Champagne gold
            ]
        case .bodyScan:
            return [
                Color(red: 0.8, green: 0.7, blue: 0.9), // Muted lavender
                Color(red: 0.6, green: 0.8, blue: 0.8)  // Soft teal
            ]
        case .gratitude:
            return [
                Color(red: 0.9, green: 0.6, blue: 0.7), // Warm coral
                Color(red: 0.9, green: 0.7, blue: 0.8)  // Dusty rose
            ]
        case .relaxation:
            return [
                Color(red: 0.9, green: 0.8, blue: 0.6), // Champagne gold
                Color(red: 0.9, green: 0.6, blue: 0.7)  // Warm coral
            ]
        }
    }
}

#Preview {
    MeditateView()
        .environmentObject(AudioManager())
        .environmentObject(SessionManager())
}
