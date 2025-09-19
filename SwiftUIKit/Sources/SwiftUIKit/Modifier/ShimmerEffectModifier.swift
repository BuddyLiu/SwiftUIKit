import SwiftUI

/// 一个用于给视图添加微光闪烁效果的 ViewModifier。
struct ShimmerEffectModifier: ViewModifier {
    @State private var isAnimating = false
    /// 微光颜色。
    let shimmerColor: Color
    /// 动画持续时间。
    let duration: Double

    /// 实现 ViewModifier 的 body 方法，应用微光闪烁效果到内容上。
    /// - Parameter content: 要应用微光闪烁效果的内容。
    /// - Returns: 带有微光闪烁效果的视图。
    func body(content: Content) -> some View {
        content
           .overlay(
                LinearGradient(
                    gradient: Gradient(colors: [
                        .clear,
                        shimmerColor.opacity(0.5),
                        .clear
                    ]),
                    startPoint: .leading,
                    endPoint: .trailing
                )
               .rotationEffect(.degrees(20))
               .offset(x: isAnimating ? 200 : -200)
               .animation(
                    Animation.linear(duration: duration)
                       .repeatForever(autoreverses: false)
                )
            )
           .onAppear {
                isAnimating = true
            }
    }
}

/// 为 View 扩展一个方法，方便应用 ShimmerEffectModifier。
extension View {
    /// 为视图添加微光闪烁效果。
    /// - Parameters:
    ///   - shimmerColor: 微光颜色，默认为白色。
    ///   - duration: 动画持续时间，默认为 1.5 秒。
    /// - Returns: 带有微光闪烁效果的视图。
    func shimmerEffect(
        shimmerColor: Color = .white,
        duration: Double = 1.5
    ) -> some View {
        modifier(ShimmerEffectModifier(
            shimmerColor: shimmerColor,
            duration: duration
        ))
    }
}

/// 提供 ShimmerEffectModifier 的预览。
struct ShimmerEffectModifier_Previews: PreviewProvider {
    static var previews: some View {
        Text("Shimmer Effect")
           .foregroundColor(.gray)
           .shimmerEffect()
    }
}
