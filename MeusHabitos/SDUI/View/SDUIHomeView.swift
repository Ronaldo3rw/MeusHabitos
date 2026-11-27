import SwiftUI

struct SDUIHomeView: View {
    
    @StateObject var viewModel: SDUIHomeViewModel = SDUIHomeViewModel()

    var body: some View {
        NavigationView {
            ScrollView(.vertical) {
                VStack(alignment: .leading, spacing: 20) {
                    ForEach(viewModel.widgets, id: \.id) { widget in
                        widget
                    }
                }
            }
            .padding()
            .navigationTitle(viewModel.title)
            navigationBarTitleDisplayMode(.inline)
                .scrollIndicators(.hidden)
        }
    }
}

#Preview {
    SDUIHomeView()
}
