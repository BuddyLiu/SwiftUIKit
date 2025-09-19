import SwiftUI

/// 自定义渐变按钮视图，使用渐变背景。
struct GradientButton: View {
    /// 按钮点击时执行的操作。
    let action: () -> Void
    /// 按钮显示的文本。
    let title: String
    /// 渐变的起始颜色。
    let startColor: Color
    /// 渐变的结束颜色。
    let endColor: Color

    var body: some View {
        Button(action: action) {
            Text(title)
               .foregroundColor(.white)
               .padding()
               .background(
                    LinearGradient(
                        gradient: Gradient(colors: [startColor, endColor]),
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
               .cornerRadius(8)
        }
    }
}

/// 提供 GradientButton 的预览。
struct GradientButton_Previews: PreviewProvider {
    static var previews: some View {
        GradientButton(
            action: {
                print("按钮被点击")
            },
            title: "渐变按钮",
            startColor: .blue,
            endColor: .purple
        )
    }
}
