import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem { Label("Home", systemImage: "house") }
            SearchView()
                .tabItem { Label("Search", systemImage: "magnifyingglass") }
            FavoritesView()
                .tabItem { Label("Favorites", systemImage: "heart") }
            QuizView()
                .tabItem { Label("Quiz", systemImage: "questionmark.circle") }
            ProfileView()
                .tabItem { Label("Profile", systemImage: "person") }
        }
        .tint(.green)
    }
}
