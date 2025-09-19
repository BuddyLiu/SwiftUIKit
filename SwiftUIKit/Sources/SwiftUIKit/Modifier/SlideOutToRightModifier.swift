import SwiftUI

/// 一个用于让视图从当前位置向右滑出的 ViewModifier。
struct SlideOutToRightModifier: ViewModifier {
    @State private var isSlidOut = false
    /// 动画持续时间。
    let duration: Double
    /// 最终偏移量。
    let finalOffset: CGFloat

    /// 实现 ViewModifier 的 body 方法，应用向右滑出的动画效果到内容上。
    /// - Parameter content: 要应用动画效果的内容。
    /// - Returns: 带有向右滑出动画效果的视图。
    func body(content: Content) -> some View {
        content
           .offset(x: isSlidOut ? finalOffset : 0)
           .animation(
                Animation.easeIn(duration: duration)
            )
           .onAppear {
                isSlidOut = true
            }
    }
}

/// 为 View 扩展一个方法，方便应用 SlideOutToRightModifier。
extension View {
    /// 为视图添加向右滑出的动画效果。
    /// - Parameters:
    ///   - duration: 动画持续时间，默认为 0.5 秒。
    ///   - finalOffset: 最终偏移量，默认为 200 点。
    /// - Returns: 带有向右滑出动画效果的视图。
    func slideOutToRight(duration: Double = 0.5, finalOffset: CGFloat = 200) -> some View {
        modifier(SlideOutToRightModifier(duration: duration, finalOffset: finalOffset))
    }
}

/// 提供 SlideOutToRightModifier 的预览。
struct SlideOutToRightModifier_Previews: PreviewProvider {
    static var previews: some View {
        Text("Slide Out To Right")
           .slideOutToRight()
    }
}
