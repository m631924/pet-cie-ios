import SwiftUI
import Playgrounds

struct ContentView: View {
    var body: some View {
        TabView {
            Tab("Annonces", systemImage: "list.bullet.clipboard.fill") {
                ListingView()
                    .toolbarBackground(Color(.normal), for: .tabBar)
                    .toolbarBackgroundVisibility(.visible, for: .tabBar)
            }
            
            Tab("Nourriture", systemImage: "pawprint.fill") {
                FoodSearchView()
                    .toolbarBackground(Color(.normal), for: .tabBar)
                    .toolbarBackgroundVisibility(.visible, for: .tabBar)
            }
            
            Tab("Publier", systemImage: "plus") {
                NewListingView()
                    .toolbarBackground(Color(.normal), for: .tabBar)
                    .toolbarBackgroundVisibility(.visible, for: .tabBar)
            }
            
            Tab("Messages", systemImage: "envelope.fill") {
                MessageView()
                    .toolbarBackground(Color(.normal), for: .tabBar)
                    .toolbarBackgroundVisibility(.visible, for: .tabBar)
            }
            
            Tab("Profile", systemImage: "person.fill") {
                UserProfileView()
                    .toolbarBackground(Color(.normal), for: .tabBar)
                    .toolbarBackgroundVisibility(.visible, for: .tabBar)
            }
        }
        .tint(Color(.darkGreen))
    }
}

#Preview {
    ContentView()
}
