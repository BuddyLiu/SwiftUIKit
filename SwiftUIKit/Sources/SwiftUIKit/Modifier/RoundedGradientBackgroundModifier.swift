import SwiftUI

/// 一个用于给视图添加圆角渐变背景效果的 ViewModifier。
struct RoundedGradientBackgroundModifier: ViewModifier {
    /// 渐变样式。
    let gradient: Gradient
    /// 圆角半径。
    let cornerRadius: CGFloat

    /// 实现 ViewModifier 的 body 方法，应用圆角渐变背景效果到内容上。
    /// - Parameter content: 要应用圆角渐变背景效果的内容。
    /// - Returns: 带有圆角渐变背景效果的视图。
    func body(content: Content) -> some View {
        content
           .background(
                RoundedRectangle(cornerRadius: cornerRadius)
                   .fill(LinearGradient(gradient: gradient, startPoint: .topLeading, endPoint: .bottomTrailing))
            )
    }
}

/// 为 View 扩展一个方法，方便应用 RoundedGradientBackgroundModifier。
extension View {
    /// 为视图添加圆角渐变背景效果。
    /// - Parameters:
    ///   - gradient: 渐变样式。
    ///   - cornerRadius: 圆角半径，默认为 8。
    /// - Returns: 带有圆角渐变背景效果的视图。
    func roundedGradientBackground(gradient: Gradient, cornerRadius: CGFloat = 8) -> some View {
        modifier(RoundedGradientBackgroundModifier(gradient: gradient, cornerRadius: cornerRadius))
    }
}

/// 提供 RoundedGradientBackgroundModifier 的预览。
struct RoundedGradientBackgroundModifier_Previews: PreviewProvider {
    static var previews: some View {
        let gradient = Gradient(colors: [.green, .yellow])
        Text("Rounded Gradient BG")
           .roundedGradientBackground(gradient: gradient)
    }
}
