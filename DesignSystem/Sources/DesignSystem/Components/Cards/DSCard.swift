import SwiftUI

public struct DSCard<Header: View, Content: View, Footer: View>: View {
    private let header: Header
    private let content: Content
    private let footer: Footer
    
    @Environment(\.dsTheme) private var theme

    public init(@ViewBuilder header: () -> Header,
                @ViewBuilder content: () -> Content,
                @ViewBuilder footer: () -> Footer) {
        self.header = header()
        self.content = content()
        self.footer = footer()
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: DSSpacing.sm) {
            header
            content
            footer
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(DSSpacing.md)
        .foregroundStyle(theme.texto)
        .background(theme.superficie, in: .rect(cornerRadius: DSRadius.md))
    }
}

public extension DSCard where Header == EmptyView, Footer == EmptyView {
    init(@ViewBuilder content: () -> Content) {
        self.init(header: { EmptyView() }, content: content, footer: { EmptyView() })
    }
}

#Preview("Light") {
    VStack {
//        DSCard(header: Text("header"),
//               content: <#T##() -> View#>, footer: <#T##() -> View#>)
    }.padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .preferredColorScheme(.light)
}

#Preview("Dark") {
    VStack {
        
    }.padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .preferredColorScheme(.dark)
}
