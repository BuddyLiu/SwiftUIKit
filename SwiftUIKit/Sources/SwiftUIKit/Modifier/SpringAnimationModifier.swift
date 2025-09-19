import SwiftUI

/// 一个用于给视图添加弹性动画效果的 ViewModifier。
struct SpringAnimationModifier: ViewModifier {
    /// 弹性响应时间。
    let response: Double
    /// 阻尼系数。
    let dampingFraction: Double
    /// 混合持续时间。
    let blendDuration: Double

    /// 实现 ViewModifier 的 body 方法，应用弹性动画效果到内容上。
    /// - Parameter content: 要应用弹性动画效果的内容。
    /// - Returns: 带有弹性动画效果的视图。
    func body(content: Content) -> some View {
        content
           .animation(
                Animation.spring(response: response, dampingFraction: dampingFraction, blendDuration: blendDuration)
            )
    }
}

/// 为 View 扩展一个方法，方便应用 SpringAnimationModifier。
extension View {
    /// 为视图添加弹性动画效果。
    /// - Parameters:
    ///   - response: 弹性响应时间，默认为 0.5 秒。
    ///   - dampingFraction: 阻尼系数，默认为 0.6。
    ///   - blendDuration: 混合持续时间，默认为 0 秒。
    /// - Returns: 带有弹性动画效果的视图。
    func springAnimation(response: Double = 0.5, dampingFraction: Double = 0.6, blendDuration: Double = 0) -> some View {
        modifier(SpringAnimationModifier(response: response, dampingFraction: dampingFraction, blendDuration: blendDuration))
    }
}

/// 提供 SpringAnimationModifier 的预览。
struct SpringAnimationModifier_Previews: PreviewProvider {
    static var previews: some View {
        Button("Spring Animation") {
            // 这里可以添加按钮点击的逻辑
        }
       .springAnimation()
    }
}
