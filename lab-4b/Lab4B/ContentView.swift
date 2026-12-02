import SwiftUI

// MARK: - REFRESH MANAGER

class LifecycleManager: ObservableObject {

    @Published var refreshCount = 0
    @Published var lastRefresh = "Not refreshed yet"

    func refresh() {
        refreshCount += 1

        lastRefresh = Date().formatted(
            date: .omitted,
            time: .standard
        )

        print("REFRESH: Data refreshed")
        print("REFRESH COUNT: \(refreshCount)")
    }
}

// MARK: - HOME SCREEN

struct ContentView: View {

    @EnvironmentObject private var manager: LifecycleManager

    var body: some View {

        NavigationStack {

            VStack(spacing: 25) {

                Text("Lifecycle Demo")
                    .font(.largeTitle)
                    .bold()

                Text("Home Screen")
                    .font(.title2)

                NavigationLink("Open Details Screen") {
                    DetailView()
                }
                .buttonStyle(.borderedProminent)

                Divider()

                Text("Refresh Information")
                    .font(.headline)

                Text("Refresh Count: \(manager.refreshCount)")
                    .font(.title3)

                Text("Last Refresh: \(manager.lastRefresh)")
                    .foregroundStyle(.secondary)

                Text("Refresh occurs when the app becomes active.")
                    .multilineTextAlignment(.center)

                Spacer()
            }
            .padding()
            .navigationTitle("Home")
            .onAppear {
                print("HOME: onAppear")
            }
            .onDisappear {
                print("HOME: onDisappear")
            }
        }
    }
}

// MARK: - DETAILS SCREEN

struct DetailView: View {

    @EnvironmentObject var manager: LifecycleManager

    var body: some View {

        VStack(spacing: 25) {

            Text("Details Screen")
                .font(.largeTitle)
                .bold()

            NavigationLink("Open Third Screen") {
                ThirdView()
            }
            .buttonStyle(.borderedProminent)

            Text("Refresh Count: \(manager.refreshCount)")

            Spacer()
        }
        .padding()
        .navigationTitle("Details")
        .onAppear {
            print("DETAIL: onAppear")
        }
        .onDisappear {
            print("DETAIL: onDisappear")
        }
    }
}

// MARK: - THIRD SCREEN

struct ThirdView: View {

    var body: some View {

        VStack(spacing: 20) {

            Text("Third Screen")
                .font(.largeTitle)
                .bold()

            Text("Navigate back to observe lifecycle callbacks.")

            Spacer()
        }
        .padding()
        .navigationTitle("Third Screen")
        .onAppear {
            print("THIRD: onAppear")
        }
        .onDisappear {
            print("THIRD: onDisappear")
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(LifecycleManager())
}
