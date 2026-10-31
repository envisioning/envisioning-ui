import SwiftUI

/// The house switch: the brand fill when on, the field rung when off, a
/// white thumb either way. The label leads and the switch trails, so a row
/// reads the same on the Mac and the phone. Use it for every on/off a
/// person sets; the system switch takes the app's tint and goes white on
/// white under a neutral one.
public struct EnvisioningSwitchToggleStyle: ToggleStyle {
    @Environment(\.isEnabled) private var isEnabled

    public init() {}

    public func makeBody(configuration: Configuration) -> some View {
        Button {
            withAnimation(.easeOut(duration: 0.15)) { configuration.isOn.toggle() }
        } label: {
            HStack(spacing: 12) {
                configuration.label
                Spacer(minLength: 12)
                Capsule()
                    .fill(configuration.isOn ? EnvisioningAccent.fill : EnvisioningSurface.field)
                    .overlay(Capsule().strokeBorder(EnvisioningSurface.controlBorder, lineWidth: configuration.isOn ? 0 : 1))
                    .frame(width: 36, height: 20)
                    .overlay(alignment: configuration.isOn ? .trailing : .leading) {
                        Circle()
                            .fill(Color.white)
                            .shadow(color: .black.opacity(0.18), radius: 1, y: 0.5)
                            .frame(width: 16, height: 16)
                            .padding(2)
                    }
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .opacity(isEnabled ? 1 : 0.45)
        .accessibilityValue(configuration.isOn ? Text("On") : Text("Off"))
    }
}

extension ToggleStyle where Self == EnvisioningSwitchToggleStyle {
    public static var envisioningSwitch: EnvisioningSwitchToggleStyle { .init() }
}
