import SwiftUI

/// 一个用于给视图添加抖动效果的 ViewModifier。
struct ShakeModifier: ViewModifier {
    @State private var shakeOffset: CGFloat = 0
    /// 抖动的次数。
    let shakes: Int
    /// 抖动的幅度。
    let amplitude: CGFloat

    /// 实现 ViewModifier 的 body 方法，应用抖动效果到内容上。
    /// - Parameter content: 要应用抖动效果的内容。
    /// - Returns: 带有抖动效果的视图。
    func body(content: Content) -> some View {
        content
           .offset(x: shakeOffset)
           .animation(
                Animation.default
                   .repeatCount(shakes, autoreverses: true)
                   .speed(10)
                   .delay(0.1)
            )
           .onAppear {
                shakeOffset = amplitude
            }
    }
}

/// 为 View 扩展一个方法，方便应用 ShakeModifier。
extension View {
    /// 为视图添加抖动效果。
    /// - Parameters:
    ///   - shakes: 抖动的次数，默认为 3。
    ///   - amplitude: 抖动的幅度，默认为 10。
    /// - Returns: 带有抖动效果的视图。
    func shake(shakes: Int = 3, amplitude: CGFloat = 10) -> some View {
        modifier(ShakeModifier(shakes: shakes, amplitude: amplitude))
    }
}

/// 提供 ShakeModifier 的预览。
struct ShakeModifier_Previews: PreviewProvider {
    static var previews: some View {
        Text("Shake me!")
           .shake()
    }
}
