import SwiftUI

/// 一个用于给视图添加阴影模糊效果的 ViewModifier。
struct ShadowBlurModifier: ViewModifier {
    /// 阴影颜色。
    let color: Color
    /// 阴影半径。
    let radius: CGFloat
    /// 阴影 x 轴偏移。
    let x: CGFloat
    /// 阴影 y 轴偏移。
    let y: CGFloat
    /// 模糊半径。
    let blur: CGFloat

    /// 实现 ViewModifier 的 body 方法，应用阴影模糊效果到内容上。
    /// - Parameter content: 要应用阴影模糊效果的内容。
    /// - Returns: 带有阴影模糊效果的视图。
    func body(content: Content) -> some View {
        content
           .shadow(color: color, radius: radius, x: x, y: y)
           .blur(radius: blur)
    }
}

/// 为 View 扩展一个方法，方便应用 ShadowBlurModifier。
extension View {
    /// 为视图添加阴影模糊效果。
    /// - Parameters:
    ///   - color: 阴影颜色，默认为半透明黑色。
    ///   - radius: 阴影半径，默认为 5。
    ///   - x: 阴影 x 轴偏移，默认为 0。
    ///   - y: 阴影 y 轴偏移，默认为 0。
    ///   - blur: 模糊半径，默认为 3。
    /// - Returns: 带有阴影模糊效果的视图。
    func shadowBlur(color: Color = .black.opacity(0.5), radius: CGFloat = 5, x: CGFloat = 0, y: CGFloat = 0, blur: CGFloat = 3) -> some View {
        modifier(ShadowBlurModifier(color: color, radius: radius, x: x, y: y, blur: blur))
    }
}

/// 提供 ShadowBlurModifier 的预览。
struct ShadowBlurModifier_Previews: PreviewProvider {
    static var previews: some View {
        Text("Shadow Blur")
           .shadowBlur()
    }
}
