import SwiftUI

/// 自定义样式文本视图，用于显示带有特定样式的文本。
struct StyledText: View {
    /// 要显示的文本内容。
    let text: String
    /// 文本的字体。
    let font: Font
    /// 文本的颜色。
    let color: Color

    var body: some View {
        Text(text)
           .font(font)
           .foregroundColor(color)
    }
}

/// 提供 StyledText 的预览。
struct StyledText_Previews: PreviewProvider {
    static var previews: some View {
        StyledText(text: "自定义样式文本", font: .title, color: .blue)
    }
}
