import SwiftUI

enum AppTab {
    case map
    case list
}

struct AppTabBar: View {

    @Binding var selection: AppTab
    let onAdd: () -> Void

    @ScaledMetric(relativeTo: .title3) private var iconHeight = Theme.Size.tabIcon
    @ScaledMetric(relativeTo: .title2) private var addButtonSize = Theme.Size.tabAdd

    var body: some View {
        HStack(alignment: .bottom, spacing: 0) {
            tabItem(.map, icon: "map", title: "Mapa", hint: "Pokazuje zgłoszenia na mapie")
            addButton
            tabItem(.list, icon: "list.bullet", title: "Lista", hint: "Pokazuje zgłoszenia jako listę")
        }
        .padding(.horizontal, Theme.Spacing.tabBarHorizontal)
        .padding(.vertical, Theme.Spacing.tabBarVertical)
        .background(Theme.Colors.surface, in: Capsule())
        .padding(.horizontal, Theme.Spacing.tabBarOuter)
        .dynamicTypeSize(...Theme.TypeSizeLimit.tabBar)
    }

    private func tabItem(_ tab: AppTab, icon: String, title: String, hint: String) -> some View {
        Button {
            selection = tab
        } label: {
            VStack(spacing: Theme.Spacing.tabItem) {
                Image(systemName: icon)
                    .font(Theme.Typography.tabIcon)
                    .frame(height: iconHeight)
                Text(title)
                    .font(Theme.Typography.tabLabel)
            }
            .foregroundStyle(selection == tab ? Theme.Colors.accent : Theme.Colors.textSecondary)
            .frame(maxWidth: .infinity, minHeight: Theme.Size.minTouchTarget)
        }
        .buttonStyle(.plain)
        .accessibilityLabel(title)
        .accessibilityHint(hint)
        .accessibilityAddTraits(selection == tab ? .isSelected : [])
        .accessibilityShowsLargeContentViewer {
            Label(title, systemImage: icon)
        }
    }

    private var addButton: some View {
        VStack(spacing: Theme.Spacing.tabItem) {
            Button(action: onAdd) {
                Image(systemName: "plus")
                    .font(Theme.Typography.tabAddIcon)
                    .foregroundStyle(Theme.Colors.onAccent)
                    .frame(width: addButtonSize, height: addButtonSize)
                    .background(Theme.Colors.accent, in: Circle())
                    .shadow(
                        color: Theme.Colors.shadow.opacity(Theme.Shadow.lightOpacity),
                        radius: Theme.Shadow.lightRadius,
                        x: 0,
                        y: Theme.Shadow.y
                    )
            }
            .buttonStyle(.plain)
            .padding(.vertical, -addButtonSize * Theme.Ratio.tabAddOverlap)
            .offset(y: -addButtonSize * Theme.Ratio.tabAddLift)
            .accessibilityLabel("Dodaj zgłoszenie")
            .accessibilityHint("Otwiera formularz nowego zgłoszenia")
            .accessibilityIdentifier("addIncidentButton")
            .accessibilityShowsLargeContentViewer {
                Label("Dodaj", systemImage: "plus")
            }

            Text("Dodaj")
                .font(Theme.Typography.tabLabel)
                .accessibilityHidden(true)
        }
        .foregroundStyle(Theme.Colors.textPrimary)
        .frame(maxWidth: .infinity)
    }
}

#Preview {
    @Previewable @State var tab: AppTab = .map
    return AppTabBar(selection: $tab, onAdd: {})
        .padding(.top, Theme.Size.tabAdd)
}
