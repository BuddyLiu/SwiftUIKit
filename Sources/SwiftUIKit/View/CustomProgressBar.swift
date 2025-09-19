import SwiftUI

/// 自定义进度条视图，用于展示进度。
struct CustomProgressBar: View {
    /// 当前进度，取值范围为 0 到 1。
    let progress: CGFloat
    /// 进度条的背景颜色。
    let backgroundColor: Color
    /// 进度条的填充颜色。
    let fillColor: Color
    /// 进度条的高度。
    let height: CGFloat

    var body: some View {
        // 背景层
        GeometryReader { geometry in
            Rectangle()
               .foregroundColor(backgroundColor)
            // 进度填充层
            Rectangle()
               .foregroundColor(fillColor)
               .frame(width: geometry.size.width * progress)
               .animation(.linear, value: progress)
        }
       .frame(height: height)
       .cornerRadius(height / 2)
    }
}

/// 提供 CustomProgressBar 的预览。
struct CustomProgressBar_Previews: PreviewProvider {
    static var previews: some View {
        CustomProgressBar(progress: 0.7, backgroundColor: .gray, fillColor: .blue, height: 10)
    }
}
