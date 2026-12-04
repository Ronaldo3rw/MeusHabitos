import Foundation
import SwiftUI
import Combine

class HabitViewModel: ObservableObject {
    
    @Published var uiState: HabitUIState = .emptyList
    
    @Published var title = "Atenção"
    @Published var headline = "Fique ligado!"
    @Published var desc = "Você está atrasado nos hábitos"
    
    func onAppear() {
        self.uiState = .loading
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            
            var rows: [HabitCardViewModel] = []
            
            rows.append(HabitCardViewModel(id: 1,
                                           icon: "https://placehold.co/150",
                                           date: "01/01/2021 00:00:00",
                                           name: "Tocar Batera",
                                           label: "Horas",
                                           value: "2",
                                           state: .green))
            
            rows.append(HabitCardViewModel(id: 2,
                                           icon: "https://placehold.co/150",
                                           date: "01/01/2021 00:00:00",
                                           name: "Tocar guitarra",
                                           label: "Horas",
                                           value: "2",
                                           state: .yellow))

            rows.append(HabitCardViewModel(id: 3,
                                           icon: "https://placehold.co/150",
                                           date: "01/01/2021 00:00:00",
                                           name: "Fazer Caminhada",
                                           label: "Km",
                                           value: "5",
                                           state: .red))

            rows.append(HabitCardViewModel(id: 4,
                                           icon: "https://placehold.co/150",
                                           date: "01/01/2021 00:00:00",
                                           name: "Fazer exercícios",
                                           label: "Horas",
                                           value: "2",
                                           state: .green))
            
            rows.append(HabitCardViewModel(id: 5,
                                           icon: "https://placehold.co/150",
                                           date: "01/01/2021 00:00:00",
                                           name: "Tocar Batera",
                                           label: "Horas",
                                           value: "2",
                                           state: .green))

            rows.append(HabitCardViewModel(id: 6,
                                           icon: "https://placehold.co/150",
                                           date: "01/01/2021 00:00:00",
                                           name: "Tocar Batera",
                                           label: "Horas",
                                           value: "2",
                                           state: .green))

            self.uiState = .fullList(rows)            
        }
        
    }
    
    
    
    
}
