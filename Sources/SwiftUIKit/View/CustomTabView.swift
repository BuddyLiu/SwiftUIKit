import SwiftUI

/// 自定义标签页视图，可切换不同的内容视图。
struct CustomTabView<Content: View>: View {
    /// 当前选中的标签页索引。
    @Binding var selectedIndex: Int
    /// 标签页的标题数组。
    let tabTitles: [String]
    /// 标签页的内容视图构建器。
    let content: Content

    init(selectedIndex: Binding<Int>, tabTitles: [String], @ViewBuilder content: () -> Content) {
        self._selectedIndex = selectedIndex
        self.tabTitles = tabTitles
        self.content = content()
    }

    var body: some View {
        VStack {
            // 标签页标题栏
            HStack {
                ForEach(0..<tabTitles.count) { index in
                    Button(action: {
                        self.selectedIndex = index
                    }) {
                        Text(tabTitles[index])
                           .foregroundColor(selectedIndex == index ? .blue : .gray)
                           .padding()
                    }
                }
            }
            // 显示当前选中的标签页内容
            content
               .opacity(selectedIndex == 0 ? 1 : 0)
               .animation(.easeInOut)
        }
    }
}

/// 提供 CustomTabView 的预览。
struct CustomTabView_Previews: PreviewProvider {
    @State static var selectedIndex = 0
    static var previews: some View {
        CustomTabView(selectedIndex: $selectedIndex, tabTitles: ["标签 1", "标签 2"]) {
            VStack {
                if selectedIndex == 0 {
                    Text("标签 1 的内容")
                } else {
                    Text("标签 2 的内容")
                }
            }
        }
    }
}
