import SwiftUI

/// 自定义卡片视图，用于包装内容并添加背景颜色、圆角和阴影效果。
struct CustomCard<Content: View>: View {
    /// 卡片内部的内容视图。
    let content: Content
    /// 卡片的背景颜色，默认为白色。
    let backgroundColor: Color
    /// 卡片的圆角半径，默认为 8。
    let cornerRadius: CGFloat
    /// 卡片的阴影半径，默认为 5。
    let shadowRadius: CGFloat
    
    /// 初始化方法，使用 @ViewBuilder 构建内容视图。
    /// - Parameters:
    ///   - content: 卡片内部的内容视图构建器。
    ///   - backgroundColor: 卡片的背景颜色，默认为白色。
    ///   - cornerRadius: 卡片的圆角半径，默认为 8。
    ///   - shadowRadius: 卡片的阴影半径，默认为 5。
    init(@ViewBuilder content: () -> Content, backgroundColor: Color = .white, cornerRadius: CGFloat = 8, shadowRadius: CGFloat = 5) {
        self.content = content()
        self.backgroundColor = backgroundColor
        self.cornerRadius = cornerRadius
        self.shadowRadius = shadowRadius
    }
    
    var body: some View {
        VStack {
            // 显示卡片内部的内容视图
            content
        }
       .padding()
       .background(backgroundColor)
       .cornerRadius(cornerRadius)
       .shadow(radius: shadowRadius)
    }
}

/// 提供 CustomCard 的预览。
struct CustomCard_Previews: PreviewProvider {
    static var previews: some View {
        CustomCard {
            Text("卡片内容示例")
        }
    }
}
