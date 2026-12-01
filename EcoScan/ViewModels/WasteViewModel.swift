import SwiftUI

final class WasteViewModel: ObservableObject {
    @Published var items: [WasteItem] = []
    @Published var tips: [Tip] = []
    @Published var questions: [QuizQuestion] = []

    // LAB CONCEPT: lazy stored property, calculated only the first time it is used.
    lazy var categoryCounts: [String: Int] = {
        Dictionary(grouping: items, by: { $0.category }).mapValues { $0.count }
    }()

    init() {
        items = JSONLoader.load("waste_items", as: [WasteItem].self) ?? []
        tips = JSONLoader.load("tips", as: [Tip].self) ?? []
        questions = JSONLoader.load("quiz", as: [QuizQuestion].self) ?? []
    }

    /// One tip per day: picks by day-of-year so it changes daily.
    var dailyTip: Tip? {
        guard !tips.isEmpty else { return nil }
        let day = Calendar.current.ordinality(of: .day, in: .year, for: Date()) ?? 0
        return tips[day % tips.count]
    }

    func items(in category: WasteCategory) -> [WasteItem] {
        items.filter { $0.category == category.rawValue }
    }

    func search(_ text: String) -> [WasteItem] {
        let q = text.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        guard !q.isEmpty else { return items }
        return items.filter {
            $0.name.lowercased().contains(q) || $0.category.lowercased().contains(q)
        }
    }
}
