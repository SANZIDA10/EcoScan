import SwiftUI
import FirebaseCore

@main
struct EcoScanApp: App {
    @StateObject private var authVM: AuthViewModel
    @StateObject private var store: FirestoreManager
    @StateObject private var wasteVM: WasteViewModel

    init() {
        FirebaseApp.configure()   // must run BEFORE any Firebase object is created
        _authVM = StateObject(wrappedValue: AuthViewModel())
        _store = StateObject(wrappedValue: FirestoreManager())
        _wasteVM = StateObject(wrappedValue: WasteViewModel())
    }

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(authVM)
                .environmentObject(store)
                .environmentObject(wasteVM)
        }
    }
}

struct RootView: View {
    @EnvironmentObject var authVM: AuthViewModel
    @EnvironmentObject var store: FirestoreManager

    var body: some View {
        Group {
            if authVM.isSignedIn {
                MainTabView()
            } else {
                AuthView()
            }
        }
        .onAppear { syncListeners() }
        .onChange(of: authVM.user?.uid) { _ in syncListeners() }
    }

    private func syncListeners() {
        if let uid = authVM.user?.uid {
            store.startListening(uid: uid)
        } else {
            store.stopListening()
        }
    }
}
