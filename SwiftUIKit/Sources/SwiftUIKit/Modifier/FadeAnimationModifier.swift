import SwiftUI

/// 一个用于给视图添加淡入淡出动画效果的 ViewModifier。
struct FadeAnimationModifier: ViewModifier {
    @State private var isVisible = false
    /// 动画持续时间。
    let duration: Double
    /// 动画延迟时间。
    let delay: Double

    /// 实现 ViewModifier 的 body 方法，应用淡入淡出动画效果到内容上。
    /// - Parameter content: 要应用淡入淡出动画效果的内容。
    /// - Returns: 带有淡入淡出动画效果的视图。
    func body(content: Content) -> some View {
        content
           .opacity(isVisible ? 1 : 0)
           .animation(
                Animation.easeInOut(duration: duration)
                   .delay(delay)
            )
           .onAppear {
                isVisible = true
            }
           .onDisappear {
                isVisible = false
            }
    }
}

/// 为 View 扩展一个方法，方便应用 FadeAnimationModifier。
extension View {
    /// 为视图添加淡入淡出动画效果。
    /// - Parameters:
    ///   - duration: 动画持续时间，默认为 0.5 秒。
    ///   - delay: 动画延迟时间，默认为 0 秒。
    /// - Returns: 带有淡入淡出动画效果的视图。
    func fadeAnimation(duration: Double = 0.5, delay: Double = 0) -> some View {
        modifier(FadeAnimationModifier(duration: duration, delay: delay))
    }
}

/// 提供 FadeAnimationModifier 的预览。
struct FadeAnimationModifier_Previews: PreviewProvider {
    static var previews: some View {
        Text("Fade Animation")
           .fadeAnimation()
    }
}
