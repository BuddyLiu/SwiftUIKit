import SwiftUI

/// 自定义分段控制器视图，用于在多个选项中进行选择。
struct CustomSegmentedControl: View {
    /// 绑定的选中索引，用于确定当前选中的分段。
    @Binding var selectedIndex: Int
    /// 分段的标题数组。
    let titles: [String]

    var body: some View {
        HStack {
            ForEach(0..<titles.count) { index in
                Button(action: {
                    self.selectedIndex = index
                }) {
                    Text(self.titles[index])
                       .padding()
                       .foregroundColor(self.selectedIndex == index ? .white : .black)
                       .background(self.selectedIndex == index ? Color.blue : Color.clear)
                       .cornerRadius(8)
                }
            }
        }
    }
}

/// 提供 CustomSegmentedControl 的预览。
struct CustomSegmentedControl_Previews: PreviewProvider {
    @State static var selectedIndex = 0
    static var previews: some View {
        CustomSegmentedControl(selectedIndex: $selectedIndex, titles: ["选项 1", "选项 2", "选项 3"])
    }
}
