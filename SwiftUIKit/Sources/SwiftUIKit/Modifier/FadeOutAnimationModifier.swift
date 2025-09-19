import SwiftUI

/// 一个用于给视图添加淡出动画效果的 ViewModifier。
struct FadeOutAnimationModifier: ViewModifier {
    @State private var isFadedOut = false
    /// 动画持续时间。
    let duration: Double

    /// 实现 ViewModifier 的 body 方法，应用淡出动画效果到内容上。
    /// - Parameter content: 要应用淡出动画效果的内容。
    /// - Returns: 带有淡出动画效果的视图。
    func body(content: Content) -> some View {
        content
           .opacity(isFadedOut ? 0 : 1)
           .animation(
                Animation.easeIn(duration: duration)
            )
           .onAppear {
                isFadedOut = true
            }
    }
}

/// 为 View 扩展一个方法，方便应用 FadeOutAnimationModifier。
extension View {
    /// 为视图添加淡出动画效果。
    /// - Parameter duration: 动画持续时间，默认为 0.5 秒。
    /// - Returns: 带有淡出动画效果的视图。
    func fadeOutAnimation(duration: Double = 0.5) -> some View {
        modifier(FadeOutAnimationModifier(duration: duration))
    }
}

/// 提供 FadeOutAnimationModifier 的预览。
struct FadeOutAnimationModifier_Previews: PreviewProvider {
    static var previews: some View {
        Text("Fade Out")
           .fadeOutAnimation()
    }
}
