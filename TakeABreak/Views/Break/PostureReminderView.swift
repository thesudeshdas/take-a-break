import SwiftUI

struct PostureReminderView: View {
    var onDismiss: () -> Void

    private let settings = SettingsManager.shared

    private var textColor: Color {
        settings.configuration.breakBackground.textColor
    }

    var body: some View {
        ZStack {
            settings.configuration.breakBackground.view
                .opacity(settings.configuration.overlayOpacity)
                .ignoresSafeArea()

            VStack(spacing: 22) {
                Image("PostureSitIcon")
                    .resizable()
                    .renderingMode(.template)
                    .scaledToFit()
                    .frame(width: 92, height: 92)
                    .foregroundStyle(textColor.opacity(0.96))
                    .shadow(color: .black.opacity(0.25), radius: 14, y: 8)

                VStack(spacing: 12) {
                    Text("Posture check")
                        .font(.system(size: 24, weight: .medium, design: .rounded))
                        .foregroundStyle(textColor)

                    Text("Sit tall, relax your shoulders, and bring your neck back to neutral.")
                        .font(.system(size: 16, weight: .regular, design: .rounded))
                        .foregroundStyle(textColor.opacity(0.70))
                        .multilineTextAlignment(.center)
                        .frame(maxWidth: 680)
                }
                .padding(.horizontal, 40)

                HStack(spacing: 16) {
                    Button("Remind later") {
                        onDismiss()
                    }
                    .buttonStyle(BreakButtonStyle())

                    Button("Got it") {
                        onDismiss()
                    }
                    .buttonStyle(BreakPrimaryButtonStyle())
                }
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}
