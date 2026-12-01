import SwiftUI

struct ItemDetailView: View {
    let item: WasteItem
    @EnvironmentObject var store: FirestoreManager

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                HStack(spacing: 14) {
                    Image(systemName: item.icon)
                        .font(.system(size: 40))
                        .foregroundColor(.green)
                    VStack(alignment: .leading) {
                        Text(item.name).font(.title).fontWeight(.bold)
                        Text(item.category).foregroundColor(.secondary)
                    }
                }

                Label(item.recyclable ? "Recyclable" : "Not recyclable (dispose carefully)",
                      systemImage: item.recyclable ? "checkmark.seal.fill" : "exclamationmark.triangle.fill")
                    .font(.subheadline)
                    .foregroundColor(item.recyclable ? .green : .orange)

                InfoCard(title: "How to Dispose", icon: "trash", text: item.disposal)
                InfoCard(title: "Recycling Information", icon: "arrow.3.trianglepath", text: item.recycling)
                InfoCard(title: "Environmental Impact", icon: "globe.europe.africa", text: item.impact)

                FavoriteButton(isFavorite: store.isFavorite(item.id)) {
                    store.toggleFavorite(item)
                }
            }
            .padding()
        }
        .navigationTitle(item.name)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            // Uses the Describable protocol (item.summary)
            ToolbarItem(placement: .topBarTrailing) {
                ShareLink(item: item.summary)
            }
        }
    }
}
