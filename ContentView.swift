import SwiftUI

struct ContentView: View {
    
    @State private var hasStarted = false
    
    var body: some View {
        NavigationStack {
            if hasStarted {
                HomeView()
            } else {
                LaunchView(hasStarted: $hasStarted)
            }
        }
        .preferredColorScheme(.dark)
    }
}
