import SwiftUI

struct ProfileView: View {
    @EnvironmentObject var authVM: AuthViewModel

    var body: some View {
        NavigationStack {
            List {
                Section("Account") {
                    Label(authVM.user?.email ?? "Unknown", systemImage: "envelope")
                }
                Section {
                    NavigationLink {
                        HistoryView()
                    } label: {
                        Label("Search History", systemImage: "clock.arrow.circlepath")
                    }
                }
                Section {
                    Button(role: .destructive) {
                        authVM.signOut()
                    } label: {
                        Label("Sign Out", systemImage: "rectangle.portrait.and.arrow.right")
                    }
                }
            }
            .navigationTitle("Profile")
        }
    }
}

struct HistoryView: View {
    @EnvironmentObject var store: FirestoreManager

    var body: some View {
        List(store.history) { entry in
            VStack(alignment: .leading) {
                Text(entry.query).font(.headline)
                Text(entry.timestamp.formatted(date: .abbreviated, time: .shortened))
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
        .overlay {
            if store.history.isEmpty {
                Text("No search history").foregroundColor(.secondary)
            }
        }
        .navigationTitle("Search History")
        .toolbar {
            Button("Clear") { store.clearHistory() }
                .disabled(store.history.isEmpty)
        }
    }
}
