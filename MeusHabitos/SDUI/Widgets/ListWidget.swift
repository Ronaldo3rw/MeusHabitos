import SwiftUI

struct ListWidget: View {
    let header: String
    let components: [ComponentProvider]
    
    var body: some View {
        VStack(spacing: 10) {
            WidgetHeaderView(header: header)
            
            VStack(alignment: .leading, spacing: 10) {
                ForEach(components, id: \.id) { component in
                    component
                }
            }
        }
    }
}

#Preview {
    ListWidget(header: "Teste", components: [ComponentProvider.descriptiveText(data: DescriptiveTextData.init(title: "Teste teste", text: "Teste 2222"))])
}
