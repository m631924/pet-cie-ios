import SwiftUI

@main struct MyApp: App {
    
    @StateObject private var listingVM = ListingViewModel()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(listingVM)
        }
    }
}
