import SwiftUI

/// 自定义标签视图，用于显示带有文本、背景颜色、文本颜色和圆角的标签。
struct CustomTag: View {
    /// 标签显示的文本。
    let text: String
    /// 标签的背景颜色。
    let backgroundColor: Color
    /// 标签的文本颜色。
    let textColor: Color
    /// 标签的圆角半径。
    let cornerRadius: CGFloat
    
    var body: some View {
        // 显示标签文本，并设置内边距、背景颜色、文本颜色和圆角
        Text(text)
           .padding(.horizontal, 8)
           .padding(.vertical, 4)
           .background(backgroundColor)
           .foregroundColor(textColor)
           .cornerRadius(cornerRadius)
    }
}

/// 提供 CustomTag 的预览。
struct CustomTag_Previews: PreviewProvider {
    static var previews: some View {
        CustomTag(text: "示例标签", backgroundColor: .blue, textColor: .white, cornerRadius: 4)
    }
}
