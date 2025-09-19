import SwiftUI

/// 一个用于给视图添加弹跳效果的 ViewModifier。
struct BounceEffectModifier: ViewModifier {
    @State private var isBouncing = false
    /// 弹跳的缩放比例。
    let bounceScale: CGFloat
    /// 动画持续时间。
    let duration: Double

    /// 实现 ViewModifier 的 body 方法，应用弹跳效果到内容上。
    /// - Parameter content: 要应用弹跳效果的内容。
    /// - Returns: 带有弹跳效果的视图。
    func body(content: Content) -> some View {
        content
           .scaleEffect(isBouncing ? bounceScale : 1)
           .animation(
                Animation.spring(response: 0.3, dampingFraction: 0.3)
                   .speed(1.5)
                   .repeatCount(1, autoreverses: false)
            )
           .onAppear {
                isBouncing = true
            }
    }
}

/// 为 View 扩展一个方法，方便应用 BounceEffectModifier。
extension View {
    /// 为视图添加弹跳效果。
    /// - Parameters:
    ///   - bounceScale: 弹跳的缩放比例，默认为 1.2。
    ///   - duration: 动画持续时间，默认为 0.5 秒。
    /// - Returns: 带有弹跳效果的视图。
    func bounceEffect(bounceScale: CGFloat = 1.2, duration: Double = 0.5) -> some View {
        modifier(BounceEffectModifier(bounceScale: bounceScale, duration: duration))
    }
}

/// 提供 BounceEffectModifier 的预览。
struct BounceEffectModifier_Previews: PreviewProvider {
    static var previews: some View {
        Rectangle()
           .fill(Color.green)
           .frame(width: 80, height: 80)
           .bounceEffect(bounceScale: 2, duration: 3)
    }
}
