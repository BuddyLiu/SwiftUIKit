import SwiftUI

/// 一个用于给视图添加放大动画效果的 ViewModifier。
struct ZoomInAnimationModifier: ViewModifier {
    @State private var isZoomedIn = false
    /// 放大比例。
    let scale: CGFloat
    /// 动画持续时间。
    let duration: Double

    /// 实现 ViewModifier 的 body 方法，应用放大动画效果到内容上。
    /// - Parameter content: 要应用放大动画效果的内容。
    /// - Returns: 带有放大动画效果的视图。
    func body(content: Content) -> some View {
        content
           .scaleEffect(isZoomedIn ? scale : 1)
           .animation(
                Animation.easeOut(duration: duration)
            )
           .onAppear {
                isZoomedIn = true
            }
    }
}

/// 为 View 扩展一个方法，方便应用 ZoomInAnimationModifier。
extension View {
    /// 为视图添加放大动画效果。
    /// - Parameters:
    ///   - scale: 放大比例，默认为 1.5。
    ///   - duration: 动画持续时间，默认为 0.3 秒。
    /// - Returns: 带有放大动画效果的视图。
    func zoomInAnimation(scale: CGFloat = 1.5, duration: Double = 0.3) -> some View {
        modifier(ZoomInAnimationModifier(scale: scale, duration: duration))
    }
}

/// 提供 ZoomInAnimationModifier 的预览。
struct ZoomInAnimationModifier_Previews: PreviewProvider {
    static var previews: some View {
        Image(systemName: "photo")
           .zoomInAnimation()
    }
}
