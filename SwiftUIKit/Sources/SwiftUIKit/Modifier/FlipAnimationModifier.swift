import SwiftUI

/// 一个用于给视图添加翻转动画效果的 ViewModifier。
struct FlipAnimationModifier: ViewModifier {
    @State private var isFlipped = false
    /// 动画持续时间。
    let duration: Double

    /// 实现 ViewModifier 的 body 方法，应用翻转动画效果到内容上。
    /// - Parameter content: 要应用翻转动画效果的内容。
    /// - Returns: 带有翻转动画效果的视图。
    func body(content: Content) -> some View {
        content
           .rotation3DEffect(
                .degrees(isFlipped ? 180 : 0),
                axis: (x: 0, y: 1, z: 0)
            )
           .animation(
                Animation.easeInOut(duration: duration)
                   .repeatForever(autoreverses: true)
            )
           .onAppear {
                isFlipped = true
            }
    }
}

/// 为 View 扩展一个方法，方便应用 FlipAnimationModifier。
extension View {
    /// 为视图添加翻转动画效果。
    /// - Parameter duration: 动画持续时间，默认为 1 秒。
    /// - Returns: 带有翻转动画效果的视图。
    func flipAnimation(duration: Double = 1) -> some View {
        modifier(FlipAnimationModifier(duration: duration))
    }
}

/// 提供 FlipAnimationModifier 的预览。
struct FlipAnimationModifier_Previews: PreviewProvider {
    static var previews: some View {
        Image(systemName: "heart.fill")
           .flipAnimation()
    }
}
