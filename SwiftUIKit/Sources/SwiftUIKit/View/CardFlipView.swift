import SwiftUI

/// 卡片翻转视图，提供卡片正反两面的展示及翻转效果
/// - 泛型 `Front`：卡片正面视图类型，需遵循 `View` 协议
/// - 泛型 `Back`：卡片背面视图类型，需遵循 `View` 协议
struct CardFlipView<Front: View, Back: View>: View {
    /// 控制卡片是否翻转的状态变量
    @State private var isFlipped: Bool = false
    /// 卡片正面视图
    let front: Front
    /// 卡片背面视图
    let back: Back
    
    /// 初始化方法，使用视图构建器接收卡片正面和背面的视图
    /// - 参数 front: 构建卡片正面视图的闭包
    /// - 参数 back: 构建卡片背面视图的闭包
    init(@ViewBuilder front: () -> Front, @ViewBuilder back: () -> Back) {
        self.front = front()
        self.back = back()
    }
    
    var body: some View {
        // 使用 ZStack 进行视图的层叠布局
        ZStack {
            if isFlipped {
                // 若卡片已翻转，显示背面视图并进行 180 度的 3D 旋转
                back
                    .rotation3DEffect(.degrees(180), axis: (x: 0, y: 1, z: 0))
            } else {
                // 若卡片未翻转，显示正面视图
                front
            }
        }
        .onTapGesture {
            // 为视图添加点击手势，点击时使用动画切换卡片的翻转状态
            withAnimation {
                self.isFlipped.toggle()
            }
        }
    }
}
