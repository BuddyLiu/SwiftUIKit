import SwiftUI

struct AdaptiveGrid<Content: View>: View {
    let items: [Int]
    let content: (Int) -> Content
    
    var body: some View {
        GeometryReader { geometry in
            let itemWidth = (geometry.size.width - 20) / 3
            LazyVGrid(columns: [GridItem(.adaptive(minimum: itemWidth))], spacing: 10) {
                ForEach(items, id: \.self) { item in
                    content(item)
                }
            }
        }
    }
}
