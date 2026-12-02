import SwiftUI

struct ConfigurationItem: Identifiable {
    let id = UUID()
    let title: String
    let value: String
    let icon: String
    let description: String
}

struct ConfigurationAuditView: View {

    @State private var completedChecks: Set<String> = []

    private var configurationItems: [ConfigurationItem] {
        let info = Bundle.main.infoDictionary ?? [:]

        let bundleID = Bundle.main.bundleIdentifier ?? "Unknown"
        let version = info["CFBundleShortVersionString"] as? String ?? "Unknown"
        let build = info["CFBundleVersion"] as? String ?? "Unknown"
        let deployment = info["MinimumOSVersion"] as? String ?? "Unknown"
        let displayName = info["CFBundleDisplayName"] as? String ?? "Unknown"

        let orientations = info["UISupportedInterfaceOrientations"] as? [String] ?? []

        let signingStyle = "Automatic (configured in Xcode target)"

        return [
            ConfigurationItem(
                title: "Application Name",
                value: displayName,
                icon: "app",
                description: "Name displayed by the operating system."
            ),
            ConfigurationItem(
                title: "Bundle Identifier",
                value: bundleID,
                icon: "shippingbox",
                description: "Unique identifier of the application."
            ),
            ConfigurationItem(
                title: "Marketing Version",
                value: version,
                icon: "tag",
                description: "User-facing application version."
            ),
            ConfigurationItem(
                title: "Build Number",
                value: build,
                icon: "number",
                description: "Internal build identifier."
            ),
            ConfigurationItem(
                title: "Deployment Target",
                value: "iOS \(deployment)",
                icon: "iphone",
                description: "Minimum supported iOS version."
            ),
            ConfigurationItem(
                title: "Signing Style",
                value: signingStyle,
                icon: "signature",
                description: "Signing style configured in the application target."
            ),
            ConfigurationItem(
                title: "Supported Orientations",
                value: orientations.map {
                    $0.replacingOccurrences(
                        of: "UIInterfaceOrientation",
                        with: ""
                    )
                }.joined(separator: ", "),
                icon: "rotate",
                description: "Orientations declared in Info.plist."
            ),
            ConfigurationItem(
                title: "Privacy Permissions",
                value: "None Required",
                icon: "lock.shield",
                description: "No sensitive permissions are requested."
            )
        ]
    }

    private let auditTasks: [(String, String)] = [
        ("targets", "Inspect project targets"),
        ("bundle", "Verify bundle identifier"),
        ("version", "Check version and build number"),
        ("deployment", "Check deployment target"),
        ("signing", "Inspect signing configuration"),
        ("orientation", "Verify supported orientations"),
        ("privacy", "Review Info.plist privacy settings"),
        ("documentation", "Review configuration documentation")
    ]

    var body: some View {
        NavigationStack {
            List {
                Section {
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Project Configuration Audit")
                            .font(.title2.bold())

                        Text("Inspect your application configuration and complete the audit checklist.")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)

                        ProgressView(
                            value: Double(completedChecks.count),
                            total: Double(auditTasks.count)
                        )
                        .tint(.green)

                        Text("\(completedChecks.count) of \(auditTasks.count) checks completed")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    .padding(.vertical, 8)
                }

                Section("Application Configuration") {
                    ForEach(configurationItems) { item in
                        ConfigurationRow(item: item)
                    }
                }

                Section("Build Information") {
                    ConfigurationValueRow(
                        title: "Build Configuration",
                        value: buildConfiguration,
                        icon: "hammer"
                    )

                    ConfigurationValueRow(
                        title: "Platform",
                        value: "iOS",
                        icon: "laptopcomputer"
                    )

                    ConfigurationValueRow(
                        title: "Device Family",
                        value: "iPhone",
                        icon: "iphone"
                    )
                }

                Section("Audit Checklist") {
                    ForEach(auditTasks, id: \.0) { task in
                        Button {
                            toggleCheck(task.0)
                        } label: {
                            HStack {
                                Image(
                                    systemName: completedChecks.contains(task.0)
                                        ? "checkmark.circle.fill"
                                        : "circle"
                                )
                                .foregroundStyle(
                                    completedChecks.contains(task.0)
                                        ? .green
                                        : .secondary
                                )

                                Text(task.1)
                                    .foregroundStyle(.primary)

                                Spacer()
                            }
                        }
                        .buttonStyle(.plain)
                    }
                }

                Section("Privacy") {
                    Label(
                        "Privacy-friendly application",
                        systemImage: "hand.raised.fill"
                    )
                    .font(.headline)

                    Text("This application does not access the camera, microphone, location, contacts or photo library. No permission prompts are necessary.")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            .navigationTitle("Lab 9")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Reset") {
                        completedChecks.removeAll()
                    }
                }
            }
        }
    }

    private var buildConfiguration: String {
        #if DEBUG
        return "Debug"
        #else
        return "Release"
        #endif
    }

    private func toggleCheck(_ id: String) {
        if completedChecks.contains(id) {
            completedChecks.remove(id)
        } else {
            completedChecks.insert(id)
        }
    }
}

struct ConfigurationRow: View {
    let item: ConfigurationItem

    var body: some View {
        VStack(alignment: .leading, spacing: 7) {
            HStack(alignment: .top, spacing: 12) {
                Image(systemName: item.icon)
                    .foregroundStyle(.blue)
                    .frame(width: 25)

                VStack(alignment: .leading, spacing: 4) {
                    Text(item.title)
                        .font(.subheadline.weight(.semibold))

                    Text(item.value)
                        .font(.subheadline)
                        .foregroundStyle(.blue)
                        .textSelection(.enabled)
                }
            }

            Text(item.description)
                .font(.caption)
                .foregroundStyle(.secondary)
                .padding(.leading, 37)
        }
        .padding(.vertical, 5)
    }
}

struct ConfigurationValueRow: View {
    let title: String
    let value: String
    let icon: String

    var body: some View {
        HStack {
            Label(title, systemImage: icon)

            Spacer()

            Text(value)
                .foregroundStyle(.secondary)
        }
    }
}

#Preview {
    ConfigurationAuditView()
}
