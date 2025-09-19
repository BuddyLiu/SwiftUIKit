import SwiftUI

/// 一个用于给视图同时添加旋转和缩放动画效果的 ViewModifier。
struct RotateAndScaleModifier: ViewModifier {
    @State private var isAnimated = false
    /// 旋转角度。
    let rotationAngle: Double
    /// 缩放比例。
    let scale: CGFloat
    /// 动画持续时间。
    let duration: Double

    /// 实现 ViewModifier 的 body 方法，应用旋转和缩放动画效果到内容上。
    /// - Parameter content: 要应用动画效果的内容。
    /// - Returns: 带有旋转和缩放动画效果的视图。
    func body(content: Content) -> some View {
        content
           .rotationEffect(.degrees(isAnimated ? rotationAngle : 0))
           .scaleEffect(isAnimated ? scale : 1)
           .animation(
                Animation.easeInOut(duration: duration)
            )
           .onAppear {
                isAnimated = true
            }
    }
}

/// 为 View 扩展一个方法，方便应用 RotateAndScaleModifier。
extension View {
    /// 为视图添加旋转和缩放动画效果。
    /// - Parameters:
    ///   - rotationAngle: 旋转角度，默认为 360 度。
    ///   - scale: 缩放比例，默认为 1.2。
    ///   - duration: 动画持续时间，默认为 1 秒。
    /// - Returns: 带有旋转和缩放动画效果的视图。
    func rotateAndScale(rotationAngle: Double = 360, scale: CGFloat = 1.2, duration: Double = 1) -> some View {
        modifier(RotateAndScaleModifier(rotationAngle: rotationAngle, scale: scale, duration: duration))
    }
}

/// 提供 RotateAndScaleModifier 的预览。
struct RotateAndScaleModifier_Previews: PreviewProvider {
    static var previews: some View {
        Circle()
           .fill(Color.purple)
           .frame(width: 50, height: 50)
           .rotateAndScale()
    }
}
