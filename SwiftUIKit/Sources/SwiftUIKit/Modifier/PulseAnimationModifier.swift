import SwiftUI

/// 一个用于给视图添加脉冲动画效果的 ViewModifier。
struct PulseAnimationModifier: ViewModifier {
    @State private var isPulsing = false
    /// 缩放比例。
    let scale: CGFloat
    /// 动画持续时间。
    let duration: Double

    /// 实现 ViewModifier 的 body 方法，应用脉冲动画效果到内容上。
    /// - Parameter content: 要应用脉冲动画效果的内容。
    /// - Returns: 带有脉冲动画效果的视图。
    func body(content: Content) -> some View {
        content
           .scaleEffect(isPulsing ? scale : 1)
           .opacity(isPulsing ? 0.5 : 1)
           .animation(
                Animation.easeInOut(duration: duration)
                   .repeatForever(autoreverses: true)
            )
           .onAppear {
                isPulsing = true
            }
    }
}

/// 为 View 扩展一个方法，方便应用 PulseAnimationModifier。
extension View {
    /// 为视图添加脉冲动画效果。
    /// - Parameters:
    ///   - scale: 缩放比例，默认为 1.1。
    ///   - duration: 动画持续时间，默认为 1 秒。
    /// - Returns: 带有脉冲动画效果的视图。
    func pulseAnimation(scale: CGFloat = 1.1, duration: Double = 1) -> some View {
        modifier(PulseAnimationModifier(scale: scale, duration: duration))
    }
}

/// 提供 PulseAnimationModifier 的预览。
struct PulseAnimationModifier_Previews: PreviewProvider {
    static var previews: some View {
        Circle()
           .fill(Color.blue)
           .frame(width: 50, height: 50)
           .pulseAnimation()
    }
}
