import SwiftUI

/// 一个用于给视图添加发光效果的 ViewModifier。
public struct GlowEffectModifier: ViewModifier {
    @State private var isGlowing = false
    /// 发光颜色。
    let glowColor: Color
    /// 发光半径。
    let glowRadius: CGFloat
    /// 动画持续时间。
    let duration: Double

    /// 实现 ViewModifier 的 body 方法，应用发光效果到内容上。
    /// - Parameter content: 要应用发光效果的内容。
    /// - Returns: 带有发光效果的视图。
    func body(content: Content) -> some View {
        content
           .shadow(color: isGlowing ? glowColor : .clear, radius: isGlowing ? glowRadius : 0)
           .animation(
                Animation.easeInOut(duration: duration)
                   .repeatForever(autoreverses: true)
            )
           .onAppear {
                isGlowing = true
            }
    }
}

/// 为 View 扩展一个方法，方便应用 GlowEffectModifier。
extension View {
    /// 为视图添加发光效果。
    /// - Parameters:
    ///   - glowColor: 发光颜色，默认为白色。
    ///   - glowRadius: 发光半径，默认为 10 点。
    ///   - duration: 动画持续时间，默认为 1 秒。
    /// - Returns: 带有发光效果的视图。
    public func glowEffect(glowColor: Color = .white, glowRadius: CGFloat = 10, duration: Double = 1) -> some View {
        modifier(GlowEffectModifier(glowColor: glowColor, glowRadius: glowRadius, duration: duration))
    }
}

/// 提供 GlowEffectModifier 的预览。
struct GlowEffectModifier_Previews: PreviewProvider {
    static var previews: some View {
        Text("Glow Effect")
           .foregroundColor(.yellow)
           .glowEffect(glowColor: .yellow)
    }
}
