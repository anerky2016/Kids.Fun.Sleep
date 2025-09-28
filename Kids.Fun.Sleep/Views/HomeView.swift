import SwiftUI

struct HomeView: View {
    @EnvironmentObject var audioManager: AudioManager
    @EnvironmentObject var sessionManager: SessionManager
    @StateObject private var contentData = ContentData()
    
    @State private var selectedTimer: SleepTimer = .thirtyMinutes
    @State private var showingTimerPicker = false
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    // Welcome Section
                    welcomeSection
                    
                    // Positive Affirmation Banner
                    affirmationBanner
                    
                    // Quick Start Section
                    quickStartSection
                    
                    // Recently Played Section
                    if !sessionManager.recentSessions.isEmpty {
                        recentlyPlayedSection
                    }
                    
                    // Quick Timer Section
                    quickTimerSection
                    
                    // Stats Section
                    statsSection
                }
                .padding()
            }
            .navigationTitle("Sleep Sounds")
            .background(
                AnimatedRainbowBackground()
            )
        }
        .sheet(isPresented: $showingTimerPicker) {
            TimerPickerView(selectedTimer: $selectedTimer)
        }
    }
    
    // MARK: - Welcome Section
    
    private var welcomeSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Sleep Sounds")
                .font(.largeTitle)
                .fontWeight(.light)
                .foregroundStyle(
                    LinearGradient(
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
                )
                .shadow(color: .black.opacity(0.1), radius: 2, x: 0, y: 1)
            
            Text("Sleep peacefully, love proudly.")
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(.ultraThinMaterial)
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(
                            LinearGradient(
                                colors: [
                                    Color(red: 0.8, green: 0.7, blue: 0.9).opacity(0.3),
                                    Color(red: 0.9, green: 0.6, blue: 0.7).opacity(0.3),
                                    Color(red: 0.6, green: 0.8, blue: 0.8).opacity(0.3)
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ),
                            lineWidth: 1
                        )
                )
        )
    }
    
    // MARK: - Affirmation Banner
    
    private var affirmationBanner: some View {
        VStack(spacing: 8) {
            Text(getRandomAffirmation())
                .font(.subheadline)
                .fontWeight(.light)
                .multilineTextAlignment(.center)
                .foregroundStyle(
                    LinearGradient(
                        colors: [
                            Color(red: 0.8, green: 0.7, blue: 0.9), // Muted lavender
                            Color(red: 0.9, green: 0.6, blue: 0.7), // Warm coral
                            Color(red: 0.6, green: 0.8, blue: 0.8)  // Soft teal
                        ],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(.ultraThinMaterial)
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(
                            LinearGradient(
                                colors: [
                                    Color(red: 0.8, green: 0.7, blue: 0.9).opacity(0.2),
                                    Color(red: 0.9, green: 0.6, blue: 0.7).opacity(0.2),
                                    Color(red: 0.6, green: 0.8, blue: 0.8).opacity(0.2)
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ),
                            lineWidth: 1
                        )
                )
        )
    }
    
    // MARK: - Quick Start Section
    
    private var quickStartSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Quick Start")
                .font(.headline)
                .fontWeight(.semibold)
            
            if let lastSession = sessionManager.getLastSession() {
                Button(action: {
                    playLastSession(lastSession)
                }) {
                    HStack {
                        Image(systemName: "play.circle.fill")
                            .font(.title2)
                            .foregroundColor(.blue)
                        
                        VStack(alignment: .leading) {
                            Text("Continue Last Session")
                                .font(.subheadline)
                                .fontWeight(.medium)
                            
                            Text(getSessionDescription(lastSession))
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        
                        Spacer()
                        
                        Image(systemName: "chevron.right")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    .padding()
                    .background(Color(.systemBackground))
                    .cornerRadius(12)
                }
                .buttonStyle(PlainButtonStyle())
            }
            
            // Popular sounds grid
            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 2), spacing: 12) {
                ForEach(Array(contentData.sleepSounds.prefix(4)), id: \.id) { sound in
                    SoundCard(sound: sound)
                }
            }
        }
    }
    
    // MARK: - Recently Played Section
    
    private var recentlyPlayedSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Recently Played")
                .font(.headline)
                .fontWeight(.semibold)
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(sessionManager.recentSessions.prefix(5), id: \.id) { session in
                        RecentSessionCard(session: session)
                    }
                }
                .padding(.horizontal)
            }
        }
    }
    
    // MARK: - Quick Timer Section
    
    private var quickTimerSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Sleep Timer")
                .font(.headline)
                .fontWeight(.semibold)
            
            Button(action: {
                showingTimerPicker = true
            }) {
                HStack {
                    Image(systemName: "timer")
                        .font(.title2)
                        .foregroundColor(.blue)
                    
                    VStack(alignment: .leading) {
                        Text("Set Sleep Timer")
                            .font(.subheadline)
                            .fontWeight(.medium)
                        
                        Text(selectedTimer.displayName)
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    
                    Spacer()
                    
                    Image(systemName: "chevron.right")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                .padding()
                .background(Color(.systemBackground))
                .cornerRadius(12)
            }
            .buttonStyle(PlainButtonStyle())
        }
    }
    
    // MARK: - Stats Section
    
    private var statsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Your Progress")
                .font(.headline)
                .fontWeight(.semibold)
            
            HStack(spacing: 16) {
                StatCard(
                    title: "Current Streak",
                    value: "\(sessionManager.currentStreak)",
                    subtitle: "days",
                    icon: "flame.fill",
                    color: .red
                )
                
                StatCard(
                    title: "Total Sessions",
                    value: "\(sessionManager.totalSessions)",
                    subtitle: "completed",
                    icon: "checkmark.circle.fill",
                    color: .purple
                )
            }
        }
    }
    
    // MARK: - Helper Methods
    
    private func playLastSession(_ session: AudioSession) {
        audioManager.play(session.content)
    }
    
    private func getSessionDescription(_ session: AudioSession) -> String {
        switch session.content {
        case .sound(let sound):
            return sound.name
        case .story(let story):
            return story.title
        case .meditation(let meditation):
            return meditation.title
        }
    }
    
    private func getRandomAffirmation() -> String {
        let affirmations = [
            "Rest with pride.",
            "Peaceful sleep, proud heart.",
            "Calm. Proud. You.",
            "Sleep in your truth.",
            "Rest easy, be you.",
            "Peaceful dreams, authentic self.",
            "Sleep with love.",
            "Rest in acceptance.",
            "Peaceful night, proud soul.",
            "Sleep well, be free."
        ]
        return affirmations.randomElement() ?? "Rest with pride."
    }
}

// MARK: - Supporting Views

struct SoundCard: View {
    let sound: SleepSound
    @EnvironmentObject var audioManager: AudioManager
    @State private var isPlaying = false
    @State private var showGlow = false
    
    var body: some View {
        Button(action: {
            audioManager.play(.sound(sound))
            withAnimation(.easeOut(duration: 0.4)) {
                showGlow = true
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
                showGlow = false
            }
        }) {
            VStack(alignment: .leading, spacing: 8) {
                Image(systemName: getSoundIcon(sound.category))
                    .font(.title2)
                    .foregroundStyle(
                        LinearGradient(
                            colors: getElegantCategoryColors(sound.category),
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                
                Text(sound.name)
                    .font(.caption)
                    .fontWeight(.medium)
                    .multilineTextAlignment(.leading)
                    .foregroundColor(.primary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(.ultraThinMaterial)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(
                                LinearGradient(
                                    colors: getElegantCategoryColors(sound.category).map { $0.opacity(0.3) },
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                ),
                                lineWidth: 1
                            )
                    )
                    .shadow(
                        color: showGlow ? getElegantCategoryColors(sound.category).first?.opacity(0.3) ?? .clear : .clear,
                        radius: showGlow ? 8 : 0
                    )
            )
        }
        .buttonStyle(PlainButtonStyle())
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

struct RecentSessionCard: View {
    let session: AudioSession
    @EnvironmentObject var audioManager: AudioManager
    
    var body: some View {
        Button(action: {
            audioManager.play(session.content)
        }) {
            VStack(alignment: .leading, spacing: 8) {
                Image(systemName: getSessionIcon(session.content))
                    .font(.title2)
                    .foregroundColor(.blue)
                
                Text(getSessionTitle(session.content))
                    .font(.caption)
                    .fontWeight(.medium)
                    .multilineTextAlignment(.leading)
                
                Text(formatDuration(session.duration))
                    .font(.caption2)
                    .foregroundColor(.secondary)
            }
            .frame(width: 120, alignment: .leading)
            .padding()
            .background(Color(.systemBackground))
            .cornerRadius(12)
        }
        .buttonStyle(PlainButtonStyle())
    }
    
    private func getSessionIcon(_ content: AudioSession.SessionContent) -> String {
        switch content {
        case .sound:
            return "waveform"
        case .story:
            return "book.fill"
        case .meditation:
            return "brain.head.profile"
        }
    }
    
    private func getSessionTitle(_ content: AudioSession.SessionContent) -> String {
        switch content {
        case .sound(let sound):
            return sound.name
        case .story(let story):
            return story.title
        case .meditation(let meditation):
            return meditation.title
        }
    }
    
    private func formatDuration(_ duration: TimeInterval) -> String {
        let minutes = Int(duration) / 60
        let seconds = Int(duration) % 60
        return String(format: "%d:%02d", minutes, seconds)
    }
}

struct StatCard: View {
    let title: String
    let value: String
    let subtitle: String
    let icon: String
    let color: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Image(systemName: icon)
                    .foregroundColor(color)
                Spacer()
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(value)
                    .font(.title2)
                    .fontWeight(.bold)
                
                Text(subtitle)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Text(title)
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
    }
}

struct TimerPickerView: View {
    @Binding var selectedTimer: SleepTimer
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        NavigationView {
            List {
                ForEach(SleepTimer.allCases, id: \.displayName) { timer in
                    Button(action: {
                        selectedTimer = timer
                        presentationMode.wrappedValue.dismiss()
                    }) {
                        HStack {
                            Text(timer.displayName)
                                .foregroundColor(.primary)
                            Spacer()
                            if timer == selectedTimer {
                                Image(systemName: "checkmark")
                                    .foregroundColor(.blue)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Sleep Timer")
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarItems(
                trailing: Button("Done") {
                    presentationMode.wrappedValue.dismiss()
                }
            )
        }
    }
}

// MARK: - Rainbow Ripple Effect

struct RainbowRippleEffect: View {
    @State private var scale: CGFloat = 0.5
    @State private var opacity: Double = 1.0
    
    var body: some View {
        Circle()
            .stroke(
                LinearGradient(
                    colors: [.red, .orange, .yellow, .green, .blue, .purple],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                ),
                lineWidth: 3
            )
            .scaleEffect(scale)
            .opacity(opacity)
            .onAppear {
                withAnimation(.easeOut(duration: 0.6)) {
                    scale = 2.0
                    opacity = 0.0
                }
            }
    }
}

// MARK: - Animated Rainbow Background

struct AnimatedRainbowBackground: View {
    @State private var animationOffset: CGFloat = 0
    
    var body: some View {
        ZStack {
            // Deep midnight blue base
            Color(red: 0.05, green: 0.1, blue: 0.2)
                .ignoresSafeArea()
            
            // Subtle pride shimmer overlay
            LinearGradient(
                colors: [
                    Color(red: 0.8, green: 0.7, blue: 0.9).opacity(0.1), // Muted lavender
                    Color(red: 0.9, green: 0.6, blue: 0.7).opacity(0.1), // Warm coral
                    Color(red: 0.6, green: 0.8, blue: 0.8).opacity(0.1), // Soft teal
                    Color(red: 0.9, green: 0.8, blue: 0.6).opacity(0.1), // Champagne gold
                    Color(red: 0.9, green: 0.7, blue: 0.8).opacity(0.1)  // Dusty rose
                ],
                startPoint: UnitPoint(x: 0 + animationOffset, y: 0),
                endPoint: UnitPoint(x: 1 - animationOffset, y: 1)
            )
            .ignoresSafeArea()
        }
        .onAppear {
            withAnimation(
                .linear(duration: 120)
                .repeatForever(autoreverses: true)
            ) {
                animationOffset = 0.2
            }
        }
    }
}

#Preview {
    HomeView()
        .environmentObject(AudioManager())
        .environmentObject(SessionManager())
}
