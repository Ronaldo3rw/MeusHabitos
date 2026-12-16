import Foundation
import SwiftUI

struct HabitView: View {
    
    @ObservedObject var viewModel: HabitViewModel
    
    var body: some View {
        ZStack {
            if case HabitUIState.loading = viewModel.uiState {
                progress
            } else {
                NavigationView {
                    ScrollView(showsIndicators: false) {
                        VStack(spacing: 16) {
                            topContainer
                            addButton
                            
                            if case HabitUIState.emptyList = viewModel.uiState {
                                
                                Spacer(minLength: 60)
                                
                                VStack {
                                    Image(systemName: "exclamationmark.octagon.fill")
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 24, height: 24, alignment: .center)
                                    
                                    Text("Nenhum hábito encontrado :(")
                                }
                                
                            } else if case HabitUIState.fullList(let rows) = viewModel.uiState {
                                
                                LazyVStack {
                                    
                                    ForEach(rows, content: HabitCardView.init(viewModel:))
                                    
                                }
                                .padding(.horizontal, 16)
                                
                            } else if case HabitUIState.error(let msg) = viewModel.uiState {
                                Text("")
                                    .alert(isPresented: .constant(true)) {
                                        Alert(title: Text("Ops! \(msg)"),
                                              message: Text("Tentar novamente?"),
                                              primaryButton: .default(Text("Sim")) {
                                            viewModel.onAppear()
                                        },
                                              secondaryButton: .cancel())
                                    }
                            }
                        }
                    }
                    .navigationTitle("Meus Hábitos")
                }
            }
        }
        .onAppear {
            viewModel.onAppear()
        }
    }
}

extension HabitView {
    var progress: some View {
        ProgressView()
    }
    
    var topContainer: some View {
        VStack(alignment: .center, spacing: 12) {
            Image(systemName: "exclamationmark.triangle")
                .resizable()
                .scaledToFit()
                .frame(width: 50, height: 50, alignment: .center)
                .foregroundStyle(Color.red)
            
            Text(viewModel.title)
                .font(Font.system(.title).bold())
                .foregroundStyle(Color.red)
            
            Text(viewModel.headline)
                .font(Font.system(.title3).bold())
                .foregroundStyle(Color("textColor"))
            
            Text(viewModel.desc)
                .font(Font.system(.subheadline))
                .foregroundStyle(Color("textColor"))
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 32)
        .overlay(
            RoundedRectangle(cornerRadius: 6)
                .stroke(Color.gray, lineWidth: 1)
        )
        .padding(.horizontal, 16)
        .padding(.top, 16)
    }
}


extension HabitView {
    var addButton: some View {
        NavigationLink(destination: Text("Tela de adicionar")
            .frame(maxWidth: .infinity, maxHeight: .infinity)) {
                Label("Criar Hábito", systemImage: "plus.app")
                    .modifier(ButtonStyle())
            }
            .padding(.horizontal, 16)
    }
}


// MARK: - PREVIEW

#Preview("Light") {
    VStack {
        let viewModel = HabitViewModel(interactor: HabitInteractor())
        HabitView(viewModel: viewModel)
//        HomeViewRouter.makeHabitView(viewModel: HabitViewModel(interactor: HabitInteractor()))
    }.padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .preferredColorScheme(.light)
}

#Preview("Dark") {
    VStack {
        let viewModel = HabitViewModel(interactor: HabitInteractor())
        HabitView(viewModel: viewModel)
//        HomeViewRouter.makeHabitView(viewModel: HabitViewModel(interactor: HabitInteractor()))
    }.padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .preferredColorScheme(.dark)
}
