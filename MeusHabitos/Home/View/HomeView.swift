import SwiftUI
import Combine

struct HomeView: View {
    
    @ObservedObject var viewModel: HomeViewModel
    
    var body: some View {
        Text("Bem vindo a Home")
            .background(Color.green)
    }
}

// MARK: - PREVIEW

#Preview("Light") {
    VStack {
        let viewModel = HomeViewModel()
        HomeView(viewModel: viewModel)
    }.padding()
    .frame(maxWidth: .infinity, maxHeight: .infinity)
    .preferredColorScheme(.light)
}

#Preview("Dark") {
    VStack {
        let viewModel = HomeViewModel()
        HomeView(viewModel: viewModel)
    }.padding()
    .frame(maxWidth: .infinity, maxHeight: .infinity)
    .preferredColorScheme(.dark)
}
