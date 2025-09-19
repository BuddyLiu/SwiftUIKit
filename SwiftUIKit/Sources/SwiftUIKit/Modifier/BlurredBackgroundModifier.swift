import SwiftUI
import UIKit // 导入 UIKit 以使用 UIBlurEffect

/// 一个用于给视图添加模糊背景效果的 ViewModifier。
public struct BlurredBackgroundModifier: ViewModifier {
    /// 模糊效果的样式。
    let style: UIBlurEffect.Style
    
    /// 实现 ViewModifier 的 body 方法，应用模糊背景效果到内容上。
    /// - Parameter content: 要应用模糊背景效果的内容。
    /// - Returns: 带有模糊背景效果的视图。
    public func body(content: Content) -> some View { // 添加 public 修饰符
        content
            .background(
                VisualEffectView(effect: UIBlurEffect(style: style))
            )
    }
}

/// 为 View 扩展一个方法，方便应用 BlurredBackgroundModifier。
public extension View {
    /// 为视图添加模糊背景效果。
    /// - Parameter style: 模糊效果的样式，默认为 `.systemMaterial`。
    /// - Returns: 带有模糊背景效果的视图。
    func blurredBackground(style: UIBlurEffect.Style = .systemMaterial) -> some View {
        modifier(BlurredBackgroundModifier(style: style))
    }
}

/// 用于创建模糊效果视图的 UIViewRepresentable。
public struct VisualEffectView: UIViewRepresentable {
    /// 模糊效果。
    let effect: UIVisualEffect?
    
    /// 创建 UIView。
    /// - Parameter context: 上下文信息。
    /// - Returns: 带有模糊效果的 UIView。
    public func makeUIView(context: UIViewRepresentableContext<VisualEffectView>) -> UIVisualEffectView { // 添加 public 修饰符
        UIVisualEffectView(effect: effect)
    }
    
    /// 更新 UIView。
    /// - Parameters:
    ///   - uiView: 要更新的 UIView。
    ///   - context: 上下文信息。
    public func updateUIView(_ uiView: UIVisualEffectView, context: UIViewRepresentableContext<VisualEffectView>) { // 添加 public 修饰符
        uiView.effect = effect
    }
}

/// 提供 BlurredBackgroundModifier 的预览。
struct BlurredBackgroundModifier_Previews: PreviewProvider {
    static var previews: some View {
        ZStack {
            Text("Blurred Background")
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .blurredBackground(style: .light)
                .padding()
        }
        .background(.blue.opacity(0.9))
    }
}
