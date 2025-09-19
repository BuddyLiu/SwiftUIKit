import SwiftUI

/// 一个用于给视图添加颜色闪烁效果的 ViewModifier。
struct ColorFlashModifier: ViewModifier {
    @State private var isFlashing = false
    /// 第一种颜色。
    let color1: Color
    /// 第二种颜色。
    let color2: Color
    /// 动画持续时间。
    let duration: Double

    /// 实现 ViewModifier 的 body 方法，应用颜色闪烁效果到内容上。
    /// - Parameter content: 要应用颜色闪烁效果的内容。
    /// - Returns: 带有颜色闪烁效果的视图。
    func body(content: Content) -> some View {
        content
           .foregroundColor(isFlashing ? color1 : color2)
           .animation(
                Animation.easeInOut(duration: duration)
                   .repeatForever(autoreverses: true)
            )
           .onAppear {
                isFlashing = true
            }
    }
}

/// 为 View 扩展一个方法，方便应用 ColorFlashModifier。
extension View {
    /// 为视图添加颜色闪烁效果。
    /// - Parameters:
    ///   - color1: 第一种颜色。
    ///   - color2: 第二种颜色。
    ///   - duration: 动画持续时间，默认为 0.5 秒。
    /// - Returns: 带有颜色闪烁效果的视图。
    func colorFlash(color1: Color, color2: Color, duration: Double = 0.5) -> some View {
        modifier(ColorFlashModifier(color1: color1, color2: color2, duration: duration))
    }
}

/// 提供 ColorFlashModifier 的预览。
struct ColorFlashModifier_Previews: PreviewProvider {
    static var previews: some View {
        Text("Color Flash")
           .colorFlash(color1: .red, color2: .blue)
    }
}
