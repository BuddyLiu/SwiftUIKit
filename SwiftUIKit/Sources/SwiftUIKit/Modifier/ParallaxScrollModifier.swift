import SwiftUI

/// 视差滚动修饰器，根据滚动偏移量实现视差滚动效果
struct ParallaxScrollModifier: ViewModifier {
    /// 视差滚动的速度因子
    let speed: CGFloat
    /// 存储滚动偏移量的状态变量
    @State private var offset: CGFloat = 0
    
    func body(content: Content) -> some View {
        content
            .offset(y: offset * speed)
            .gesture(
                // 添加拖动手势，根据手势的偏移量更新 `offset`
                DragGesture()
                    .onChanged { value in
                        self.offset = value.translation.height
                    }
                    .onEnded { _ in
                        // 手势结束时，使用动画将 `offset` 重置为 0
                        withAnimation {
                            self.offset = 0
                        }
                    }
            )
    }
}

extension View {
    /// 为 `View` 扩展一个方法，方便应用 `ParallaxScrollModifier`
    func parallaxScroll(speed: CGFloat) -> some View {
        modifier(ParallaxScrollModifier(speed: speed))
    }
}
