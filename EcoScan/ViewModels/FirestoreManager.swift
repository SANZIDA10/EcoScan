import SwiftUI
import FirebaseAuth
import FirebaseFirestore

/// Favorites and search history, stored per user:
/// users/{uid}/favorites/{itemId}
/// users/{uid}/history/{autoId}
final class FirestoreManager: ObservableObject {
    // LAB CONCEPT: type (static) properties belong to the type, not an instance.
    static let historyLimit = 50
    static let recentShown = 5

    @Published var favoriteIDs: Set<String> = []
    @Published var history: [HistoryEntry] = []

    private var db: Firestore { Firestore.firestore() }
    private var favListener: ListenerRegistration?
    private var histListener: ListenerRegistration?
    private var uid: String? { Auth.auth().currentUser?.uid }

    func startListening(uid: String) {
        stopListening()
        let userDoc = db.collection("users").document(uid)

        favListener = userDoc.collection("favorites").addSnapshotListener { [weak self] snap, error in
            if let error = error { print("Favorites error: \(error)"); return }
            guard let docs = snap?.documents else { return }
            self?.favoriteIDs = Set(docs.map { $0.documentID })
        }

        histListener = userDoc.collection("history")
            .order(by: "timestamp", descending: true)
            .limit(to: FirestoreManager.historyLimit)
            .addSnapshotListener { [weak self] snap, error in
                if let error = error { print("History error: \(error)"); return }
                guard let docs = snap?.documents else { return }
                self?.history = docs.compactMap { doc in
                    let data = doc.data()
                    guard let query = data["query"] as? String else { return nil }
                    let date = (data["timestamp"] as? Timestamp)?.dateValue() ?? Date()
                    return HistoryEntry(id: doc.documentID, query: query, timestamp: date)
                }
            }
    }

    func stopListening() {
        favListener?.remove()
        histListener?.remove()
        favListener = nil
        histListener = nil
        favoriteIDs = []
        history = []
    }

    func isFavorite(_ id: String) -> Bool { favoriteIDs.contains(id) }

    func toggleFavorite(_ item: WasteItem) {
        guard let uid = uid else { return }
        let ref = db.collection("users").document(uid).collection("favorites").document(item.id)
        if favoriteIDs.contains(item.id) {
            ref.delete()
        } else {
            ref.setData([
                "name": item.name,
                "category": item.category,
                "createdAt": Timestamp(date: Date())
            ])
        }
    }

    func addHistory(_ query: String) {
        let trimmed = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard let uid = uid, !trimmed.isEmpty else { return }
        db.collection("users").document(uid).collection("history").addDocument(data: [
            "query": trimmed,
            "timestamp": Timestamp(date: Date())
        ])
    }

    func clearHistory() {
        guard let uid = uid else { return }
        db.collection("users").document(uid).collection("history").getDocuments { snap, _ in
            snap?.documents.forEach { $0.reference.delete() }
        }
    }
}
