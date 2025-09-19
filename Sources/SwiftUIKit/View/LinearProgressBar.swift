import SwiftUI

/// 自定义线性进度条视图，用于显示进度。
struct LinearProgressBar: View {
    /// 当前进度，范围从 0 到 1。
    let progress: CGFloat
    /// 进度条的背景颜色。
    let backgroundColor: Color
    /// 进度条的填充颜色。
    let fillColor: Color

    var body: some View {
        GeometryReader { geometry in
            // 进度条背景
            Rectangle()
               .foregroundColor(backgroundColor)
            // 进度条填充部分
            Rectangle()
               .foregroundColor(fillColor)
               .frame(width: geometry.size.width * progress)
        }
       .frame(height: 10)
       .cornerRadius(5)
    }
}

/// 提供 LinearProgressBar 的预览。
struct LinearProgressBar_Previews: PreviewProvider {
    static var previews: some View {
        LinearProgressBar(progress: 0.7, backgroundColor: .gray, fillColor: .blue)
    }
}
