import SwiftUI

struct GridWidget: View {
    let header: String
    let components: [ComponentProvider]
    
    private let numberColumns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var body: some View {
        VStack(spacing: 10) {
            WidgetHeaderView(header: header)
            
            LazyVGrid(columns: numberColumns, spacing: 10) {
                ForEach(components, id: \.id) { component in
                    component
                }
            }
        }
    }
}
