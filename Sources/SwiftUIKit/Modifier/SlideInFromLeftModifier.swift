import SwiftUI

/// 一个用于让视图从左侧滑入的 ViewModifier。
struct SlideInFromLeftModifier: ViewModifier {
    @State private var isSlidIn = false
    /// 动画持续时间。
    let duration: Double
    /// 初始偏移量。
    let initialOffset: CGFloat

    /// 实现 ViewModifier 的 body 方法，应用从左侧滑入的动画效果到内容上。
    /// - Parameter content: 要应用动画效果的内容。
    /// - Returns: 带有从左侧滑入动画效果的视图。
    func body(content: Content) -> some View {
        content
           .offset(x: isSlidIn ? 0 : -initialOffset)
           .animation(
                Animation.easeOut(duration: duration)
            )
           .onAppear {
                isSlidIn = true
            }
    }
}

/// 为 View 扩展一个方法，方便应用 SlideInFromLeftModifier。
extension View {
    /// 为视图添加从左侧滑入的动画效果。
    /// - Parameters:
    ///   - duration: 动画持续时间，默认为 0.5 秒。
    ///   - initialOffset: 初始偏移量，默认为 200 点。
    /// - Returns: 带有从左侧滑入动画效果的视图。
    func slideInFromLeft(duration: Double = 0.5, initialOffset: CGFloat = 200) -> some View {
        modifier(SlideInFromLeftModifier(duration: duration, initialOffset: initialOffset))
    }
}

/// 提供 SlideInFromLeftModifier 的预览。
struct SlideInFromLeftModifier_Previews: PreviewProvider {
    static var previews: some View {
        Text("Slide In From Left")
           .slideInFromLeft()
    }
}
