import Foundation
import Combine

@MainActor
class SDUIHomeViewModel: ObservableObject {
    @Published var title: String = ""
    @Published var widgets: [WidgetProvider] = []
    
    init() {
        fetchUI()
    }
    
    func fetchUI() {
        Task {
            do {
                let data = try Stubber.dashboard.getMockData()
                title = data.title
                widgets = data.widgets
            } catch {
                print("Deu erro: \(error)")
            }
        }
    }
}
