import SwiftUI

/// 一个用于给视图添加旋转动画效果的 ViewModifier。
struct RotateAnimationModifier: ViewModifier {
    @State private var isRotating = false
    /// 动画持续时间。
    let duration: Double
    /// 重复次数。
    let repeatCount: Int

    /// 实现 ViewModifier 的 body 方法，应用旋转动画效果到内容上。
    /// - Parameter content: 要应用旋转动画效果的内容。
    /// - Returns: 带有旋转动画效果的视图。
    func body(content: Content) -> some View {
        content
           .rotationEffect(.degrees(isRotating ? 360 : 0))
           .animation(
                Animation.linear(duration: duration)
                   .repeatCount(repeatCount, autoreverses: false)
            )
           .onAppear {
                isRotating = true
            }
    }
}

/// 为 View 扩展一个方法，方便应用 RotateAnimationModifier。
extension View {
    /// 为视图添加旋转动画效果。
    /// - Parameters:
    ///   - duration: 动画持续时间，默认为 1 秒。
    ///   - repeatCount: 重复次数，默认为无限次。
    /// - Returns: 带有旋转动画效果的视图。
    func rotateAnimation(duration: Double = 1, repeatCount: Int = .max) -> some View {
        modifier(RotateAnimationModifier(duration: duration, repeatCount: repeatCount))
    }
}

/// 提供 RotateAnimationModifier 的预览。
struct RotateAnimationModifier_Previews: PreviewProvider {
    static var previews: some View {
        Text("Rotating Text")
           .rotateAnimation()
    }
}
