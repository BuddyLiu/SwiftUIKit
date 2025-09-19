import SwiftUI

/// 一个用于给视图添加抖动效果的 ViewModifier。
struct JiggleEffectModifier: ViewModifier {
    @State private var isJiggling = false
    /// 抖动角度。
    let jiggleAngle: Angle
    /// 动画持续时间。
    let duration: Double

    /// 实现 ViewModifier 的 body 方法，应用抖动效果到内容上。
    /// - Parameter content: 要应用抖动效果的内容。
    /// - Returns: 带有抖动效果的视图。
    func body(content: Content) -> some View {
        content
           .rotationEffect(isJiggling ? jiggleAngle : .zero)
           .animation(
                Animation.easeInOut(duration: duration)
                   .repeatForever(autoreverses: true)
            )
           .onAppear {
                isJiggling = true
            }
    }
}

/// 为 View 扩展一个方法，方便应用 JiggleEffectModifier。
extension View {
    /// 为视图添加抖动效果。
    /// - Parameters:
    ///   - jiggleAngle: 抖动角度，默认为 5 度。
    ///   - duration: 动画持续时间，默认为 0.2 秒。
    /// - Returns: 带有抖动效果的视图。
    func jiggleEffect(
        jiggleAngle: Angle = .degrees(5),
        duration: Double = 0.2
    ) -> some View {
        modifier(JiggleEffectModifier(
            jiggleAngle: jiggleAngle,
            duration: duration
        ))
    }
}

/// 提供 JiggleEffectModifier 的预览。
struct JiggleEffectModifier_Previews: PreviewProvider {
    static var previews: some View {
        Image(systemName: "exclamationmark.triangle.fill")
           .foregroundColor(.yellow)
           .jiggleEffect()
    }
}
