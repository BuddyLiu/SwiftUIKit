import SwiftUI

/// 一个用于在用户滑动时隐藏视图的 ViewModifier。
struct SwipeHideModifier: ViewModifier {
    @State private var offset: CGFloat = 0
    /// 滑动隐藏的阈值。
    let threshold: CGFloat

    /// 实现 ViewModifier 的 body 方法，应用滑动隐藏效果到内容上。
    /// - Parameter content: 要应用滑动隐藏效果的内容。
    /// - Returns: 带有滑动隐藏效果的视图。
    func body(content: Content) -> some View {
        content
           .offset(y: offset)
           .gesture(
                DragGesture()
                   .onChanged { gesture in
                        offset = gesture.translation.height
                    }
                   .onEnded { gesture in
                        if gesture.translation.height > threshold {
                            offset = 200 // 隐藏视图
                        } else {
                            offset = 0
                        }
                    }
            )
    }
}

/// 为 View 扩展一个方法，方便应用 SwipeHideModifier。
extension View {
    /// 为视图添加滑动隐藏效果。
    /// - Parameter threshold: 滑动隐藏的阈值，默认为 50。
    /// - Returns: 带有滑动隐藏效果的视图。
    func swipeHide(threshold: CGFloat = 50) -> some View {
        modifier(SwipeHideModifier(threshold: threshold))
    }
}

/// 提供 SwipeHideModifier 的预览。
struct SwipeHideModifier_Previews: PreviewProvider {
    static var previews: some View {
        Text("Swipe to Hide")
           .swipeHide()
    }
}
