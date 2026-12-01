import SwiftUI

struct FavoritesView: View {
    @EnvironmentObject var vm: WasteViewModel
    @EnvironmentObject var store: FirestoreManager

    var favorites: [WasteItem] {
        vm.items.filter { store.favoriteIDs.contains($0.id) }
    }

    var body: some View {
        NavigationStack {
            Group {
                if favorites.isEmpty {
                    VStack(spacing: 10) {
                        Image(systemName: "heart.slash")
                            .font(.largeTitle)
                            .foregroundColor(.secondary)
                        Text("No favorites yet")
                            .foregroundColor(.secondary)
                    }
                } else {
                    List {
                        ForEach(favorites) { item in
                            NavigationLink(value: item) {
                                WasteRow(item: item)
                            }
                        }
                        .onDelete { offsets in
                            for index in offsets {
                                store.toggleFavorite(favorites[index])
                            }
                        }
                    }
                }
            }
            .navigationTitle("Favorites")
            .navigationDestination(for: WasteItem.self) { item in
                ItemDetailView(item: item)
            }
        }
    }
}
