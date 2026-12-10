import SwiftUI

struct SettingsView: View {
    @State private var showConfirmation = false
    
    var favoritesStore: FavoritesStore
    
    var body: some View {
        VStack {
            Text("Settings")
                .font(.title)
            Spacer()
            Button("ERASE USER DATA") {
                showConfirmation = true
            }
            .alert("Do you wish to delete all persistent user data?", isPresented: $showConfirmation) {
                Button("Delete", role: .destructive) {
                    favoritesStore.eraseFavorites()
                }
                Button("Cancel", role: .cancel) { }
            }
            Spacer()
        }
    }
}

#Preview {
    SettingsView(favoritesStore: FavoritesStore())
}
