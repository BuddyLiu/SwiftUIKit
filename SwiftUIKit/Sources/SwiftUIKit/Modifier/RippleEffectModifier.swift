import SwiftUI

/// 涟漪效果修饰器，为视图添加点击涟漪动画效果
struct RippleEffectModifier: ViewModifier {
    /// 控制涟漪动画是否正在进行的状态变量
    @State private var isAnimating: Bool = false
    /// 涟漪的缩放比例
    @State private var rippleScale: CGFloat = 0
    /// 涟漪的透明度
    @State private var rippleOpacity: Double = 1
    
    func body(content: Content) -> some View {
        ZStack {
            content
            Circle()
                .fill(Color.blue.opacity(rippleOpacity))
                .scaleEffect(rippleScale)
                .opacity(rippleOpacity)
                .animation(
                    // 定义涟漪动画的效果和完成回调
                    Animation.easeOut(duration: 0.5)
                )
        }
        .gesture(
            // 添加点击手势，点击时触发涟漪动画
            TapGesture()
                .onEnded { _ in
                }
        )
    }
}

extension View {
    /// 为 `View` 扩展一个方法，方便应用 `RippleEffectModifier`
    func rippleEffect() -> some View {
        modifier(RippleEffectModifier())
    }
}
