import SwiftUI

struct TipCard: View {
    let text: String
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Label("Daily Eco Tip", systemImage: "lightbulb.fill")
                .font(.headline)
                .foregroundColor(.green)
            Text(text)
                .font(.subheadline)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(Color.green.opacity(0.12))
        .cornerRadius(12)
    }
}

struct InfoCard: View {
    let title: String
    let icon: String
    let text: String
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Label(title, systemImage: icon)
                .font(.headline)
            Text(text)
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(Color.gray.opacity(0.1))
        .cornerRadius(12)
    }
}

struct WasteRow: View {
    let item: WasteItem
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: item.icon)
                .frame(width: 32)
                .foregroundColor(.green)
            VStack(alignment: .leading) {
                Text(item.name).font(.headline)
                Text(item.category).font(.caption).foregroundColor(.secondary)
            }
            Spacer()
            Image(systemName: item.recyclable ? "arrow.3.trianglepath" : "xmark.circle")
                .foregroundColor(item.recyclable ? .green : .red)
        }
    }
}

/// Same idea as the LikeButton from Lab 2, driven by a value passed in.
struct FavoriteButton: View {
    let isFavorite: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack {
                Image(systemName: isFavorite ? "heart.fill" : "heart")
                Text(isFavorite ? "Saved to Favorites" : "Add to Favorites")
            }
            .font(.headline)
            .frame(maxWidth: .infinity)
            .padding()
            .foregroundColor(isFavorite ? .white : .red)
            .background(isFavorite ? Color.red : Color.red.opacity(0.1))
            .cornerRadius(10)
        }
    }
}
