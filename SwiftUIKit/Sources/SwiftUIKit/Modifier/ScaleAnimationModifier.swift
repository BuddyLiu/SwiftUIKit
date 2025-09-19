import SwiftUI

/// 一个用于给视图添加缩放动画效果的 ViewModifier。
struct ScaleAnimationModifier: ViewModifier {
    @State private var isScaled: Bool = false
    /// 缩放比例因子。
    let scaleFactor: CGFloat
    /// 动画持续时间。
    let duration: Double

    /// 实现 ViewModifier 的 body 方法，应用缩放动画效果到内容上。
    /// - Parameter content: 要应用缩放动画效果的内容。
    /// - Returns: 带有缩放动画效果的视图。
    func body(content: Content) -> some View {
        content
           .scaleEffect(isScaled ? scaleFactor : 1)
           .animation(
                Animation.easeInOut(duration: duration)
                   .repeatForever(autoreverses: true)
            )
           .onAppear {
                isScaled = true
            }
    }
}

/// 为 View 扩展一个方法，方便应用 ScaleAnimationModifier。
extension View {
    /// 为视图添加缩放动画效果。
    /// - Parameters:
    ///   - scaleFactor: 缩放比例因子，默认为 1.1。
    ///   - duration: 动画持续时间，默认为 0.5 秒。
    /// - Returns: 带有缩放动画效果的视图。
    func scaleAnimation(scaleFactor: CGFloat = 1.1, duration: Double = 0.5) -> some View {
        modifier(ScaleAnimationModifier(scaleFactor: scaleFactor, duration: duration))
    }
}

/// 提供 ScaleAnimationModifier 的预览。
struct ScaleAnimationModifier_Previews: PreviewProvider {
    static var previews: some View {
        Text("Scaling Text")
           .scaleAnimation()
    }
}
