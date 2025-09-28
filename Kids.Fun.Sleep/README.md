# Pride Sleep App

A modern, inclusive iOS sleep app designed to help LGBTQ+ individuals and allies fall asleep faster and sleep more soundly. Built with SwiftUI and focused on offline-first functionality with pride-themed content and supportive messaging.

## Features

### Core Features
- **Sleep Sounds/Music**: Rain, ocean, fireplace, white noise, pink noise, brown noise, fan, and more
- **Sleep Stories**: 10-25 minute calming narratives with multiple narrator voices
- **Guided Meditations**: 3-7 minute sessions with themes like breathing, body scan, and gratitude

### Supporting Features
- **Sleep Timer**: Options for 15m, 30m, 60m, end of track, or custom duration
- **Quick Start**: One-tap "Play last session" functionality
- **Offline Mode**: Bundled sounds and stories available without internet
- **Accessibility**: VoiceOver support, large tap targets, and haptic feedback
- **Progress Tracking**: Session history, streaks, and statistics

## Architecture

### Models
- `SleepSound`: Audio content for sleep sounds
- `SleepStory`: Narrative content for sleep stories
- `Meditation`: Guided meditation content
- `AudioSession`: Session tracking and history
- `SleepTimer`: Timer configuration options

### Managers
- `AudioManager`: Handles audio playback with AVAudioEngine/AVPlayer
- `SessionManager`: Manages session history and statistics
- `ContentData`: Provides bundled content data

### Views
- `HomeView`: Main dashboard with quick start and recent sessions
- `SoundsView`: Browse and play sleep sounds
- `StoriesView`: Browse and play sleep stories
- `MeditateView`: Browse and play guided meditations
- `ProfileView`: User settings, statistics, and preferences

## Technical Requirements

- **Platform**: iOS 15.0+
- **Framework**: SwiftUI
- **Audio**: AVAudioEngine/AVPlayer with seamless loop support
- **Offline Support**: Pre-bundled audio files
- **Privacy**: No account required; iCloud for preferences only
- **Background Playback**: Continues playing when screen is off

## Content

### Sleep Sounds (8 tracks)
- Rain, Ocean Waves, Fireplace, White Noise
- Pink Noise, Brown Noise, Fan, Forest

### Sleep Stories (5 stories)
- The Cozy Cabin (15 min)
- Ocean Dreams (20 min)
- Starlight Journey (18 min)
- Mountain Retreat (22 min)
- Garden of Dreams (16 min)

### Meditations (6 sessions)
- Deep Breathing (3 min)
- Body Scan (5 min)
- Gratitude Practice (3 min)
- Evening Relaxation (7 min)
- 4-7-8 Breathing (5 min)
- Progressive Muscle Relaxation (7 min)

## Getting Started

1. Open the project in Xcode
2. Build and run on iOS Simulator or device
3. The app will work with bundled content immediately

## Audio Files

To add your own audio files:
1. Place MP3 files in the app bundle
2. Update the `ContentData.swift` file with your file names
3. Ensure files are properly formatted for seamless looping

## Accessibility

The app includes comprehensive accessibility support:
- VoiceOver navigation
- Large tap targets (minimum 44pt)
- High contrast support
- Haptic feedback for interactions
- Audio descriptions for content

## Privacy

- No user accounts required
- No data collection
- Local storage only
- Optional iCloud sync for preferences
- No analytics or tracking

## Future Enhancements

- Siri Shortcuts integration
- Home screen widgets
- Multi-sound mixing
- iPad-optimized layout
- Premium content library
- Family sharing support

## License

This project is for educational and personal use. Audio content licensing must be obtained separately for commercial use.
