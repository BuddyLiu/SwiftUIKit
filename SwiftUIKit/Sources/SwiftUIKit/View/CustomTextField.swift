import SwiftUI

/// 自定义文本输入框视图，带有占位符和边框样式。
struct CustomTextField: View {
    /// 文本输入框绑定的文本内容。
    @Binding var text: String
    /// 占位符文本。
    let placeholder: String
    /// 文本输入框的边框颜色。
    let borderColor: Color

    var body: some View {
        TextField(placeholder, text: $text)
           .padding()
           .overlay(
                RoundedRectangle(cornerRadius: 8)
                   .stroke(borderColor, lineWidth: 1)
            )
    }
}

/// 提供 CustomTextField 的预览。
struct CustomTextField_Previews: PreviewProvider {
    @State static var text = ""
    static var previews: some View {
        CustomTextField(text: $text, placeholder: "请输入文本", borderColor: .gray)
    }
}
