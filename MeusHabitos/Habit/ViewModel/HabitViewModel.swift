import Foundation
import SwiftUI
import Combine

class HabitViewModel: ObservableObject {
    
    @Published var uiState: HabitUIState = .loading
    
    @Published var title = ""
    @Published var headline = ""
    @Published var desc = ""
    
    private var cancellableRequest: AnyCancellable?
    private let interactor: HabitInteractor
    
    init(interactor: HabitInteractor) {
        self.interactor = interactor
    }
    
    deinit {
        cancellableRequest?.cancel()
    }
    
    func onAppear() {
        self.uiState = .emptyList
        
        cancellableRequest = interactor.fetchHabits()
            .receive(on: DispatchQueue.main)
            .sink(receiveCompletion: { completion in
                switch completion {
                case .failure(let appError):
                    self.uiState = .error(appError.message)
                    break
                case .finished:
                    break
                }
            }, receiveValue: { response in
                
                if response.isEmpty {
                    self.uiState = .emptyList
                    
                    self.title = ""
                    self.headline = ""
                    self.desc = ""
                } else {
                    self.uiState = .fullList(
                        response.map {
                            let lastDate = $0.lastDate?.toDate(sourcePattern: "yyy-MM-dd'T'HH:mm:ss",
                                                               destPattern: "dd/MM/yyy HH:mm") ?? ""
                            
                            var state = Color.green
                            self.title = "Muito Bom!"
                            self.headline = "Seus Habitos estão em dia!"
                            self.desc = ""
                            
                            let dateToCompare = $0.lastDate?.toDate(sourcePattern: "yyyy-MM-dd'T'HH:mm:ss") ?? Date()
                            
                            if dateToCompare < Date() {
                                var state = Color.red
                                self.title = "Atenção!"
                                self.headline = "Fique ligado!"
                                self.desc = "Você está atrasado nos seus hábitos!"
                            }
                            
                            return HabitCardViewModel(id: $0.id,
                                                      icon: $0.iconUrl ?? "",
                                                      date: lastDate,
                                                      name: $0.name,
                                                      label: $0.label,
                                                      value: "\($0.value ?? 0)",
                                                      state: state)
                        }
                    )
                }
            })
        
        
        
        
        
        
        
        
        
//        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
//            
//            var rows: [HabitCardViewModel] = []
//
//            rows.append(HabitCardViewModel(id: 1,
//                                           icon: "https://placehold.co/150",
//                                           date: "01/01/2021 00:00:00",
//                                           name: "Tocar Batera",
//                                           label: "Horas",
//                                           value: "2",
//                                           state: .green))
//            
//            rows.append(HabitCardViewModel(id: 2,
//                                           icon: "https://placehold.co/150",
//                                           date: "01/01/2021 00:00:00",
//                                           name: "Tocar guitarra",
//                                           label: "Horas",
//                                           value: "2",
//                                           state: .yellow))
//
//            rows.append(HabitCardViewModel(id: 3,
//                                           icon: "https://placehold.co/150",
//                                           date: "01/01/2021 00:00:00",
//                                           name: "Fazer Caminhada",
//                                           label: "Km",
//                                           value: "5",
//                                           state: .red))
//
//            rows.append(HabitCardViewModel(id: 4,
//                                           icon: "https://placehold.co/150",
//                                           date: "01/01/2021 00:00:00",
//                                           name: "Fazer exercícios",
//                                           label: "Horas",
//                                           value: "2",
//                                           state: .green))
//            
//            rows.append(HabitCardViewModel(id: 5,
//                                           icon: "https://placehold.co/150",
//                                           date: "01/01/2021 00:00:00",
//                                           name: "Tocar Batera",
//                                           label: "Horas",
//                                           value: "2",
//                                           state: .green))
//
//            rows.append(HabitCardViewModel(id: 6,
//                                           icon: "https://placehold.co/150",
//                                           date: "01/01/2021 00:00:00",
//                                           name: "Tocar Batera",
//                                           label: "Horas",
//                                           value: "2",
//                                           state: .green))
//
//            self.uiState = .error("Falha interna no servidor!")
//        }
//        
    }
    
    
    
    
}
  
