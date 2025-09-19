import SwiftUI

/// 瀑布流布局组件
/// - 支持动态列数配置
/// - 支持水平和垂直两种滚动方向
/// - 支持自定义间距
/// - 支持动画效果
struct WaterfallFlowLayout<Content: View, T: Identifiable>: View {
    /// 数据源
    let items: [T]
    /// 列数
    let columns: Int
    /// 水平间距
    let horizontalSpacing: CGFloat
    /// 垂直间距
    let verticalSpacing: CGFloat
    /// 滚动方向
    let scrollDirection: Axis
    /// 是否启用动画
    let enableAnimation: Bool
    /// 内容构建器
    let content: (T) -> Content
    
    /// 初始化方法
    /// - Parameters:
    ///   - items: 数据源
    ///   - columns: 列数，默认2列
    ///   - horizontalSpacing: 水平间距，默认10
    ///   - verticalSpacing: 垂直间距，默认10
    ///   - scrollDirection: 滚动方向，默认垂直
    ///   - enableAnimation: 是否启用动画，默认true
    ///   - content: 内容构建闭包
    init(items: [T],
         columns: Int = 2,
         horizontalSpacing: CGFloat = 10,
         verticalSpacing: CGFloat = 10,
         scrollDirection: Axis = .vertical,
         enableAnimation: Bool = true,
         @ViewBuilder content: @escaping (T) -> Content) {
        self.items = items
        self.columns = columns
        self.horizontalSpacing = horizontalSpacing
        self.verticalSpacing = verticalSpacing
        self.scrollDirection = scrollDirection
        self.enableAnimation = enableAnimation
        self.content = content
    }
    
    var body: some View {
        GeometryReader { geometry in
            ScrollView(scrollDirection) {
                self.generateContent(in: geometry)
                    .animation(enableAnimation ? .spring() : nil)
            }
        }
    }
    
    /// 生成布局内容
    private func generateContent(in geometry: GeometryProxy) -> some View {
        let columnWidth = (geometry.size.width - CGFloat(columns - 1) * horizontalSpacing) / CGFloat(columns)
        var columnHeights = [CGFloat](repeating: 0, count: columns)
        
        return ZStack(alignment: .topLeading) {
            ForEach(items) { item in
                let shortestColumn = columnHeights.enumerated().min { $0.element < $1.element }!.offset
                let xOffset = (columnWidth + horizontalSpacing) * CGFloat(shortestColumn)
                let yOffset = columnHeights[shortestColumn]
                
                self.content(item)
                    .frame(width: columnWidth)
                    .alignmentGuide(.top, computeValue: { _ in
                        columnHeights[shortestColumn] += $0.height + verticalSpacing
                        return -yOffset
                    })
                    .alignmentGuide(.leading, computeValue: { _ in
                        return -xOffset
                    })
                    .padding(.bottom, verticalSpacing)
                    .padding(.trailing, horizontalSpacing)
            }
        }
    }
}
