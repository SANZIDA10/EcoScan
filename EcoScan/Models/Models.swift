import SwiftUI

enum WasteCategory: String, CaseIterable, Identifiable, Hashable {
    case plastic = "Plastic"
    case paper = "Paper"
    case glass = "Glass"
    case metal = "Metal"
    case organic = "Organic"
    case ewaste = "E-Waste"

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .plastic: return "waterbottle"
        case .paper: return "newspaper"
        case .glass: return "wineglass"
        case .metal: return "cylinder"
        case .organic: return "leaf"
        case .ewaste: return "iphone"
        }
    }

    var color: Color {
        switch self {
        case .plastic: return .blue
        case .paper: return .brown
        case .glass: return .teal
        case .metal: return .gray
        case .organic: return .green
        case .ewaste: return .orange
        }
    }
}

struct WasteItem: Identifiable, Codable, Hashable {
    let id: String
    let name: String
    let category: String
    let icon: String
    let recyclable: Bool
    let disposal: String
    let recycling: String
    let impact: String
}

struct Tip: Identifiable, Codable {
    let id: Int
    let text: String
}

struct QuizQuestion: Identifiable, Codable {
    let id: Int
    let question: String
    let options: [String]
    let answerIndex: Int
}

// LAB CONCEPT: custom protocol (Lab 2). Defines WHAT is required, not HOW.
protocol Describable {
    var summary: String { get }
}

extension WasteItem: Describable {
    var summary: String {
        "\(name) (\(category)): \(recyclable ? "Recyclable" : "Not recyclable")"
    }
}

extension QuizQuestion: Describable {
    var summary: String { question }
}

struct HistoryEntry: Identifiable {
    let id: String
    let query: String
    let timestamp: Date
}
