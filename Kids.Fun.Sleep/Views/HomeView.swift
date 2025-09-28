import SwiftUI

struct HomeView: View {
    @EnvironmentObject var audioManager: AudioManager
    @EnvironmentObject var sessionManager: SessionManager
    @Environment(\.colorScheme) var colorScheme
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
                    
                    // Sleep Timer Card
                    sleepTimerCard
                    
                    // Quick Start Section
                    quickStartSection
                    
                    // Progress Section
                    progressSection
                    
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
        .sheet(isPresented: $showingTimerPicker) {
            TimerPickerView(selectedTimer: $selectedTimer)
        }
    }
    
    // MARK: - Welcome Section
    
    private var welcomeSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Sleep Sounds")
                .font(.system(size: 28, weight: .bold, design: .rounded))
                .foregroundStyle(
                    LinearGradient(
                        colors: [
                            Color(hex: "#E8A9E6"), // Lavender
                            Color(hex: "#FFCBA4"), // Coral
                            Color(hex: "#A4E5E0"), // Teal
                            Color(hex: "#C0C2FF")  // Soft Blue
                        ],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
                .shadow(color: .black.opacity(0.3), radius: 1, x: 0, y: 1)
            
            Text("Sleep peacefully, love proudly.")
                .font(.system(size: 14, weight: .regular))
                .foregroundColor(colorScheme == .dark ? Color(hex: "#B0B0B0") : Color(hex: "#707070"))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 20)
        .padding(.vertical, 16)
    }
    
    // MARK: - Affirmation Banner
    
    private var affirmationBanner: some View {
        Text("Sleep in your truth.")
            .font(.system(size: 16, weight: .medium))
            .multilineTextAlignment(.center)
            .foregroundStyle(
                LinearGradient(
                    colors: [
                        Color(hex: "#E8A9E6"), // Lavender
                        Color(hex: "#FFCBA4"), // Coral
                        Color(hex: "#A4E5E0"), // Teal
                        Color(hex: "#C0C2FF")  // Soft Blue
                    ],
                    startPoint: .leading,
                    endPoint: .trailing
                )
            )
            .frame(maxWidth: .infinity)
            .padding(.horizontal, 20)
            .padding(.vertical, 16)
    }
    
    // MARK: - Sleep Timer Card
    
    private var sleepTimerCard: some View {
        Button(action: {
            // TODO: Implement sleep timer functionality
        }) {
            HStack(spacing: 16) {
                Image(systemName: "clock")
                    .font(.system(size: 24, weight: .medium))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [
                                Color(hex: "#E8A9E6"), // Lavender
                                Color(hex: "#FFCBA4"), // Coral
                                Color(hex: "#A4E5E0"), // Teal
                                Color(hex: "#C0C2FF")  // Soft Blue
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                
                VStack(alignment: .leading, spacing: 4) {
                    Text("Set Sleep Timer")
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(.white)
                    
                    Text("30 minutes")
                        .font(.system(size: 14, weight: .regular))
                        .foregroundColor(Color(hex: "#A0A0A0"))
                }
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(Color(hex: "#A0A0A0"))
            }
            .frame(maxWidth: .infinity)
            .frame(height: 70)
            .padding(.horizontal, 20)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color(hex: "#1A1C2C"))
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(
                                LinearGradient(
                                    colors: [
                                        Color(hex: "#E8A9E6").opacity(0.5),
                                        Color(hex: "#FFCBA4").opacity(0.5),
                                        Color(hex: "#A4E5E0").opacity(0.5),
                                        Color(hex: "#C0C2FF").opacity(0.5)
                                    ],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                ),
                                lineWidth: 1
                            )
                    )
                    .shadow(color: .black.opacity(0.2), radius: 2, x: 0, y: 1)
            )
        }
        .buttonStyle(PlainButtonStyle())
        .padding(.horizontal, 20)
    }
    
    // MARK: - Progress Section
    
    private var progressSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Your Progress")
                .font(.system(size: 18, weight: .semibold))
                .foregroundColor(.white)
                .padding(.horizontal, 20)
            
            HStack(spacing: 12) {
                // Current Streak Card
                ProgressCard(
                    icon: "flame.fill",
                    value: "\(sessionManager.currentStreak)",
                    label: "Day Streak",
                    gradientColors: [Color(hex: "#FFCBA4"), Color(hex: "#E6A5A5")] // Coral to Dusty Rose
                )
                
                // Total Sessions Card
                ProgressCard(
                    icon: "checkmark.circle.fill",
                    value: "\(sessionManager.totalSessions)",
                    label: "Total Sessions",
                    gradientColors: [Color(hex: "#A4E5E0"), Color(hex: "#C0C2FF")] // Teal to Soft Blue
                )
            }
            .padding(.horizontal, 20)
        }
    }
    
    // MARK: - Quick Start Section
    
    private var quickStartSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Quick Start")
                .font(.system(size: 18, weight: .semibold))
                .foregroundColor(.white)
                .padding(.horizontal, 20)
            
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
                    QuickStartCard(sound: sound)
                }
            }
            .padding(.horizontal, 20)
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

// MARK: - Color Extension

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (1, 1, 1, 0)
        }

        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue:  Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}

// MARK: - Progress Card

struct ProgressCard: View {
    let icon: String
    let value: String
    let label: String
    let gradientColors: [Color]
    @Environment(\.colorScheme) var colorScheme
    
    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.system(size: 24, weight: .medium))
                .foregroundStyle(
                    LinearGradient(
                        colors: gradientColors,
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
            
            Text(value)
                .font(.system(size: 28, weight: .bold))
                .foregroundColor(colorScheme == .dark ? .white : Color(hex: "#222222"))
            
            Text(label)
                .font(.system(size: 12, weight: .regular))
                .foregroundColor(colorScheme == .dark ? Color(hex: "#A0A0A0") : Color(hex: "#808080"))
        }
        .frame(width: 165, height: 100)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(colorScheme == .dark ? Color(hex: "#1A1C2C") : Color.white)
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(
                            LinearGradient(
                                colors: gradientColors.map { $0.opacity(0.4) },
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ),
                            lineWidth: 1
                        )
                )
                .shadow(
                    color: colorScheme == .dark ? .black.opacity(0.2) : Color(hex: "#E0E0E0"),
                    radius: 2, x: 0, y: 1
                )
        )
    }
}

// MARK: - Quick Start Card

struct QuickStartCard: View {
    let sound: SleepSound
    @EnvironmentObject var audioManager: AudioManager
    @Environment(\.colorScheme) var colorScheme
    @State private var isPressed = false
    
    var body: some View {
        Button(action: {
            audioManager.play(.sound(sound))
        }) {
            VStack(spacing: 8) {
                Image(systemName: getSoundIcon(sound.category))
                    .font(.system(size: 24, weight: .medium))
                    .foregroundStyle(
                        LinearGradient(
                            colors: getCategoryGradientColors(sound.category),
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                
                Text(sound.name)
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(colorScheme == .dark ? .white : Color(hex: "#222222"))
                    .multilineTextAlignment(.center)
                    .lineLimit(2)
            }
            .frame(width: 160, height: 100)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(colorScheme == .dark ? Color(hex: "#1A1C2C") : Color.white)
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(
                                LinearGradient(
                                    colors: getCategoryGradientColors(sound.category).map { $0.opacity(0.4) },
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                ),
                                lineWidth: 1
                            )
                    )
                    .shadow(
                        color: colorScheme == .dark ? .black.opacity(0.2) : Color(hex: "#E0E0E0"),
                        radius: 2, x: 0, y: 1
                    )
            )
            .scaleEffect(isPressed ? 0.95 : 1.0)
            .shadow(
                color: isPressed ? getCategoryGradientColors(sound.category).first?.opacity(0.3) ?? .clear : .clear,
                radius: isPressed ? 8 : 0
            )
        }
        .buttonStyle(PlainButtonStyle())
        .onLongPressGesture(minimumDuration: 0, maximumDistance: .infinity, pressing: { pressing in
            withAnimation(.easeInOut(duration: 0.1)) {
                isPressed = pressing
            }
        }, perform: {})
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
    
    private func getCategoryGradientColors(_ category: SleepSound.SoundCategory) -> [Color] {
        switch category {
        case .nature:
            return [Color(hex: "#A4E5E0"), Color(hex: "#FFD9A0")] // Teal to Champagne
        case .ambient:
            return [Color(hex: "#E8A9E6"), Color(hex: "#A4E5E0")] // Lavender to Teal
        case .noise:
            return [Color(hex: "#FFCBA4"), Color(hex: "#E6A5A5")] // Coral to Dusty Rose
        case .music:
            return [Color(hex: "#FFD9A0"), Color(hex: "#FFCBA4")] // Champagne to Coral
        }
    }
}

// MARK: - Animated Rainbow Background

struct AnimatedRainbowBackground: View {
    @State private var animationOffset: CGFloat = 0
    
    var body: some View {
        ZStack {
            // Primary background gradient
            LinearGradient(
                colors: [
                    Color(hex: "#0D0E1A"), // Top
                    Color(hex: "#1A1C2C")  // Bottom
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            // Subtle rainbow shimmer overlay
            LinearGradient(
                colors: [
                    Color(hex: "#E8A9E6").opacity(0.05), // Lavender
                    Color(hex: "#FFCBA4").opacity(0.05), // Coral
                    Color(hex: "#A4E5E0").opacity(0.05), // Teal
                    Color(hex: "#C0C2FF").opacity(0.05), // Soft Blue
                    Color(hex: "#FFD9A0").opacity(0.05), // Champagne Gold
                    Color(hex: "#E6A5A5").opacity(0.05)  // Dusty Rose
                ],
                startPoint: UnitPoint(x: 0 + animationOffset, y: 0),
                endPoint: UnitPoint(x: 1 - animationOffset, y: 1)
            )
            .ignoresSafeArea()
        }
        .onAppear {
            withAnimation(
                .linear(duration: 30)
                .repeatForever(autoreverses: true)
            ) {
                animationOffset = 0.1
            }
        }
    }
}

#Preview {
    HomeView()
        .environmentObject(AudioManager())
        .environmentObject(SessionManager())
}
