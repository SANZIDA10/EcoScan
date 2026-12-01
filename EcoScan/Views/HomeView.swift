import SwiftUI

struct HomeView: View {
    @EnvironmentObject var vm: WasteViewModel
    private let columns = [GridItem(.flexible()), GridItem(.flexible())]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    if let tip = vm.dailyTip {
                        TipCard(text: tip.text)
                    }

                    Text("Waste Categories")
                        .font(.title2)
                        .fontWeight(.bold)

                    LazyVGrid(columns: columns, spacing: 14) {
                        ForEach(WasteCategory.allCases) { cat in
                            NavigationLink(value: cat) {
                                VStack(spacing: 8) {
                                    Image(systemName: cat.icon)
                                        .font(.largeTitle)
                                    Text(cat.rawValue)
                                        .font(.headline)
                                    Text("\(vm.categoryCounts[cat.rawValue] ?? 0) items")
                                        .font(.caption)
                                }
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 24)
                                .foregroundColor(.white)
                                .background(cat.color)
                                .cornerRadius(14)
                            }
                        }
                    }
                }
                .padding()
            }
            .navigationTitle("EcoScan")
            .navigationDestination(for: WasteCategory.self) { cat in
                CategoryListView(category: cat)
            }
            .navigationDestination(for: WasteItem.self) { item in
                ItemDetailView(item: item)
            }
        }
    }
}

struct CategoryListView: View {
    let category: WasteCategory
    @EnvironmentObject var vm: WasteViewModel

    var body: some View {
        List(vm.items(in: category)) { item in
            NavigationLink(value: item) {
                WasteRow(item: item)
            }
        }
        .navigationTitle(category.rawValue)
    }
}
