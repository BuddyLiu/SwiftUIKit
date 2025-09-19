import SwiftUI

/// 一个用于给文本添加抖动效果的 ViewModifier。
struct ShakyTextModifier: ViewModifier {
    @State private var offset: CGFloat = 0
    /// 抖动幅度。
    let amplitude: CGFloat
    /// 动画持续时间。
    let duration: Double

    /// 实现 ViewModifier 的 body 方法，应用抖动效果到内容上。
    /// - Parameter content: 要应用抖动效果的内容。
    /// - Returns: 带有抖动效果的视图。
    func body(content: Content) -> some View {
        content
           .offset(x: offset)
           .animation(
                Animation.easeInOut(duration: duration)
                   .repeatForever(autoreverses: true)
            )
           .onAppear {
                offset = amplitude
            }
    }
}

/// 为 View 扩展一个方法，方便应用 ShakyTextModifier。
extension View {
    /// 为视图添加抖动效果。
    /// - Parameters:
    ///   - amplitude: 抖动幅度，默认为 2。
    ///   - duration: 动画持续时间，默认为 0.1 秒。
    /// - Returns: 带有抖动效果的视图。
    func shakyText(amplitude: CGFloat = 2, duration: Double = 0.1) -> some View {
        modifier(ShakyTextModifier(amplitude: amplitude, duration: duration))
    }
}

/// 提供 ShakyTextModifier 的预览。
struct ShakyTextModifier_Previews: PreviewProvider {
    static var previews: some View {
        Text("Shaky Text")
           .shakyText()
    }
}
