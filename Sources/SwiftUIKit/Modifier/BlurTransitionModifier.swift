import SwiftUI

/// 模糊过渡修饰器，用于在视图出现和消失时添加模糊过渡效果
struct BlurTransitionModifier: ViewModifier {
    /// 控制视图是否模糊的状态变量
    @State private var isBlurred: Bool = false
    
    func body(content: Content) -> some View {
        content
            .blur(radius: isBlurred ? 10 : 0)
            .animation(.easeInOut(duration: 0.5))
            .onAppear {
                // 视图出现时，使用动画移除模糊效果
                withAnimation {
                    self.isBlurred = false
                }
            }
            .onDisappear {
                // 视图消失时，使用动画添加模糊效果
                withAnimation {
                    self.isBlurred = true
                }
            }
    }
}

extension View {
    /// 为 `View` 扩展一个方法，方便应用 `BlurTransitionModifier`
    func blurTransition() -> some View {
        modifier(BlurTransitionModifier())
    }
}
