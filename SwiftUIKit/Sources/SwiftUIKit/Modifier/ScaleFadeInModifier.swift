import SwiftUI

/// 一个用于给视图添加缩放并淡入效果的 ViewModifier。
struct ScaleFadeInModifier: ViewModifier {
    @State private var isScaledAndVisible = false
    /// 初始缩放比例。
    let scale: CGFloat
    /// 动画持续时间。
    let duration: Double

    /// 实现 ViewModifier 的 body 方法，应用缩放并淡入效果到内容上。
    /// - Parameter content: 要应用缩放并淡入效果的内容。
    /// - Returns: 带有缩放并淡入效果的视图。
    func body(content: Content) -> some View {
        content
           .scaleEffect(isScaledAndVisible ? 1 : scale)
           .opacity(isScaledAndVisible ? 1 : 0)
           .animation(
                Animation.easeOut(duration: duration)
            )
           .onAppear {
                isScaledAndVisible = true
            }
    }
}

/// 为 View 扩展一个方法，方便应用 ScaleFadeInModifier。
extension View {
    /// 为视图添加缩放并淡入效果。
    /// - Parameters:
    ///   - scale: 初始缩放比例，默认为 0.5。
    ///   - duration: 动画持续时间，默认为 0.3 秒。
    /// - Returns: 带有缩放并淡入效果的视图。
    func scaleFadeIn(scale: CGFloat = 0.5, duration: Double = 0.3) -> some View {
        modifier(ScaleFadeInModifier(scale: scale, duration: duration))
    }
}

/// 提供 ScaleFadeInModifier 的预览。
struct ScaleFadeInModifier_Previews: PreviewProvider {
    static var previews: some View {
        Image(systemName: "star.fill")
           .scaleFadeIn()
    }
}
