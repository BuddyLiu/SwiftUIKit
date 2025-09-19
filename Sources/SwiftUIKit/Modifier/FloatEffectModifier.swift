import SwiftUI

/// 一个用于给视图添加漂浮效果的 ViewModifier。
struct FloatEffectModifier: ViewModifier {
    @State private var isFloating = false
    /// 垂直偏移量。
    let verticalOffset: CGFloat
    /// 动画持续时间。
    let duration: Double

    /// 实现 ViewModifier 的 body 方法，应用漂浮效果到内容上。
    /// - Parameter content: 要应用漂浮效果的内容。
    /// - Returns: 带有漂浮效果的视图。
    func body(content: Content) -> some View {
        content
           .offset(y: isFloating ? -verticalOffset : 0)
           .animation(
                Animation.easeInOut(duration: duration)
                   .repeatForever(autoreverses: true)
            )
           .onAppear {
                isFloating = true
            }
    }
}

/// 为 View 扩展一个方法，方便应用 FloatEffectModifier。
extension View {
    /// 为视图添加漂浮效果。
    /// - Parameters:
    ///   - verticalOffset: 垂直偏移量，默认为 10 点。
    ///   - duration: 动画持续时间，默认为 1.5 秒。
    /// - Returns: 带有漂浮效果的视图。
    func floatEffect(
        verticalOffset: CGFloat = 10,
        duration: Double = 1.5
    ) -> some View {
        modifier(FloatEffectModifier(
            verticalOffset: verticalOffset,
            duration: duration
        ))
    }
}

/// 提供 FloatEffectModifier 的预览。
struct FloatEffectModifier_Previews: PreviewProvider {
    static var previews: some View {
        Image(systemName: "cloud.fill")
           .floatEffect()
    }
}
