import SwiftUI

struct SearchView: View {
    @EnvironmentObject var vm: WasteViewModel
    @EnvironmentObject var store: FirestoreManager
    @State private var text = ""

    var body: some View {
        NavigationStack {
            List {
                if text.isEmpty && !store.history.isEmpty {
                    Section("Recent Searches") {
                        ForEach(store.history.prefix(FirestoreManager.recentShown)) { entry in
                            Button {
                                text = entry.query
                            } label: {
                                Label(entry.query, systemImage: "clock")
                            }
                        }
                    }
                }

                Section(text.isEmpty ? "All Items" : "Results") {
                    ForEach(vm.search(text)) { item in
                        NavigationLink(value: item) {
                            WasteRow(item: item)
                        }
                        .simultaneousGesture(TapGesture().onEnded {
                            store.addHistory(item.name)
                        })
                    }
                }
            }
            .navigationTitle("Search")
            .searchable(text: $text, prompt: "Search plastic, battery, can...")
            .onSubmit(of: .search) { store.addHistory(text) }
            .navigationDestination(for: WasteItem.self) { item in
                ItemDetailView(item: item)
            }
        }
    }
}
