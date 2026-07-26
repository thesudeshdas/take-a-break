import Foundation

struct BreakConfiguration: Codable, Equatable {
    // Work interval
    var workDurationMinutes: Int = AppConstants.defaultWorkMinutes
    // Break interval
    var breakDurationSeconds: Int = AppConstants.defaultBreakSeconds
    // Pre-break warning (seconds before break)
    var preBreakWarningSeconds: Int = AppConstants.defaultPreBreakWarningSeconds
    // Whether to use 20-20-20 rule preset
    var use202020Rule: Bool = true

    // Posture reminders
    var postureReminderEnabled: Bool = true
    var postureReminderIntervalMinutes: Int = AppConstants.defaultPostureReminderMinutes
    var postureReminderDisplaySeconds: Int = AppConstants.defaultPostureReminderDisplaySeconds

    // Smart pause toggles
    var pauseDuringScreenRecording: Bool = true
    var pauseDuringVideoCalls: Bool = true
    var pauseDuringFullscreen: Bool = true

    // Sound
    var breakStartSound: BreakSoundType = .chime
    var breakEndSound: BreakSoundType = .bell
    var soundVolume: Double = 0.7
    var soundEnabled: Bool = true

    // Appearance
    var breakBackground: BreakBackgroundType = .gradientBlue
    var customMessage: String = "Look at something 20 feet away"
    var showMotivationalQuotes: Bool = true
    var overlayOpacity: Double = 0.4
    var blurRadius: Double = 10

    // Behavior
    var launchAtLogin: Bool = false
    var strictMode: Bool = false

    private enum CodingKeys: String, CodingKey {
        case workDurationMinutes
        case breakDurationSeconds
        case preBreakWarningSeconds
        case use202020Rule
        case postureReminderEnabled
        case postureReminderIntervalMinutes
        case postureReminderDisplaySeconds
        case pauseDuringScreenRecording
        case pauseDuringVideoCalls
        case pauseDuringFullscreen
        case breakStartSound
        case breakEndSound
        case soundVolume
        case soundEnabled
        case breakBackground
        case customMessage
        case showMotivationalQuotes
        case overlayOpacity
        case blurRadius
        case launchAtLogin
        case strictMode
    }

    init() {}

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        workDurationMinutes = try container.decodeIfPresent(Int.self, forKey: .workDurationMinutes) ?? AppConstants.defaultWorkMinutes
        breakDurationSeconds = try container.decodeIfPresent(Int.self, forKey: .breakDurationSeconds) ?? AppConstants.defaultBreakSeconds
        preBreakWarningSeconds = try container.decodeIfPresent(Int.self, forKey: .preBreakWarningSeconds) ?? AppConstants.defaultPreBreakWarningSeconds
        use202020Rule = try container.decodeIfPresent(Bool.self, forKey: .use202020Rule) ?? true
        postureReminderEnabled = try container.decodeIfPresent(Bool.self, forKey: .postureReminderEnabled) ?? true
        postureReminderIntervalMinutes = try container.decodeIfPresent(Int.self, forKey: .postureReminderIntervalMinutes) ?? AppConstants.defaultPostureReminderMinutes
        postureReminderDisplaySeconds = try container.decodeIfPresent(Int.self, forKey: .postureReminderDisplaySeconds) ?? AppConstants.defaultPostureReminderDisplaySeconds
        pauseDuringScreenRecording = try container.decodeIfPresent(Bool.self, forKey: .pauseDuringScreenRecording) ?? true
        pauseDuringVideoCalls = try container.decodeIfPresent(Bool.self, forKey: .pauseDuringVideoCalls) ?? true
        pauseDuringFullscreen = try container.decodeIfPresent(Bool.self, forKey: .pauseDuringFullscreen) ?? true
        breakStartSound = try container.decodeIfPresent(BreakSoundType.self, forKey: .breakStartSound) ?? .chime
        breakEndSound = try container.decodeIfPresent(BreakSoundType.self, forKey: .breakEndSound) ?? .bell
        soundVolume = try container.decodeIfPresent(Double.self, forKey: .soundVolume) ?? 0.7
        soundEnabled = try container.decodeIfPresent(Bool.self, forKey: .soundEnabled) ?? true
        breakBackground = try container.decodeIfPresent(BreakBackgroundType.self, forKey: .breakBackground) ?? .gradientBlue
        customMessage = try container.decodeIfPresent(String.self, forKey: .customMessage) ?? "Look at something 20 feet away"
        showMotivationalQuotes = try container.decodeIfPresent(Bool.self, forKey: .showMotivationalQuotes) ?? true
        overlayOpacity = try container.decodeIfPresent(Double.self, forKey: .overlayOpacity) ?? 0.4
        blurRadius = try container.decodeIfPresent(Double.self, forKey: .blurRadius) ?? 10
        launchAtLogin = try container.decodeIfPresent(Bool.self, forKey: .launchAtLogin) ?? false
        strictMode = try container.decodeIfPresent(Bool.self, forKey: .strictMode) ?? false
    }

    mutating func apply2020Rule() {
        workDurationMinutes = AppConstants.defaultWorkMinutes
        breakDurationSeconds = AppConstants.defaultBreakSeconds
        preBreakWarningSeconds = AppConstants.defaultPreBreakWarningSeconds
        customMessage = "Look at something 20 feet away"
        use202020Rule = true
    }
}
