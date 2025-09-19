import SwiftUI

/// 一个用于给视图添加渐变边框效果的 ViewModifier。
struct GradientBorderModifier: ViewModifier {
    /// 渐变样式。
    let gradient: Gradient
    /// 边框线宽。
    let lineWidth: CGFloat

    /// 实现 ViewModifier 的 body 方法，应用渐变边框效果到内容上。
    /// - Parameter content: 要应用渐变边框效果的内容。
    /// - Returns: 带有渐变边框效果的视图。
    func body(content: Content) -> some View {
        content
           .overlay(
                RoundedRectangle(cornerRadius: 8)
                   .stroke(
                        LinearGradient(gradient: gradient, startPoint: .topLeading, endPoint: .bottomTrailing),
                        lineWidth: lineWidth
                    )
            )
    }
}

/// 为 View 扩展一个方法，方便应用 GradientBorderModifier。
extension View {
    /// 为视图添加渐变边框效果。
    /// - Parameters:
    ///   - gradient: 渐变样式。
    ///   - lineWidth: 边框线宽，默认为 2。
    /// - Returns: 带有渐变边框效果的视图。
    func gradientBorder(gradient: Gradient, lineWidth: CGFloat = 2) -> some View {
        modifier(GradientBorderModifier(gradient: gradient, lineWidth: lineWidth))
    }
}

/// 提供 GradientBorderModifier 的预览。
struct GradientBorderModifier_Previews: PreviewProvider {
    static var previews: some View {
        let gradient = Gradient(colors: [.red, .blue])
        Text("Gradient Border")
           .gradientBorder(gradient: gradient)
    }
}
