import SwiftUI

struct SplashView: View {
    
    @ObservedObject var viewModel: SplashViewModel
    
    var body: some View {
        Group {
            switch viewModel.uiState {
            case .loading:
                loadingView()
            case .goToSignUpScreen:
                viewModel.goToSignUpView()
            case .goToSignInScreen:
                viewModel.goToSignInView()
            case .goToHomeScreen:
                viewModel.goToHomeView()
            case .error(let msg):
                loadingView(error: msg)
            
            }
        }.onAppear(perform: viewModel.onAppear)
//        .onAppear {
//            viewModel.onAppear()
//        }
    }
}

// MARK: - Extension

extension SplashView {
    func loadingView(error: String? = nil) -> some View {
        ZStack {
            Image("logo")
                .resizable()
                .scaledToFit()
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .padding(20)
                .ignoresSafeArea()
            
            if let error = error {
                Text("")
                    .alert(isPresented: .constant(true)) {
                        Alert(title: Text("Meus Hábitos"),
                              message: Text(error),
                              dismissButton: .default(Text("Ok")){
                            // Faz alguma coisa
                        })
                    }
            }
        }
    }
}

// MARK: - PREVIEW

#Preview("Light") {
    VStack {
        let viewModel = SplashViewModel(interactor: SplashInteractor())
        SplashView(viewModel: viewModel)
    }.padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .preferredColorScheme(.light)
}

#Preview("Dark") {
    VStack {
        let viewModel = SplashViewModel(interactor: SplashInteractor())
        SplashView(viewModel: viewModel)
    }.padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .preferredColorScheme(.dark)
}
