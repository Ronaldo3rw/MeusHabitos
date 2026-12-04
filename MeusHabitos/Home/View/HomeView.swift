import SwiftUI
import Combine

struct HomeView: View {
    
    @ObservedObject var viewModel: HomeViewModel
    
    @State var selection = 0
        
    var body: some View {
        TabView(selection: $selection) {
            
            viewModel.habitView()
            
//            Text("Conteúdo de Hábitos \(selection)")
                .tabItem {
                    Image(systemName: "checklist")
                    Text("Hábitos")
                }.tag(0)
            
            Text("Conteúdo de Gráficos \(selection)")
                .tabItem {
                    Image(systemName: "chart.bar.xaxis")
                    Text("Gráficos")
                }.tag(1)
            
            Text("Conteúdo de Perfil \(selection)")
                .tabItem {
                    Image(systemName: "person.crop.circle")
                    Text("Perfil")
                }.tag(2)
        }
        .accentColor(Color.green)
        .onAppear() {
            UITabBar.appearance().backgroundColor = .lightGreen
            UITabBar.appearance().unselectedItemTintColor = .white
        }
        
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
