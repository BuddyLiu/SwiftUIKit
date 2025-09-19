import SwiftUI

/// 自定义星级评分视图，用于显示评分。
struct StarRatingView: View {
    /// 当前评分，范围从 0 到 5。
    let rating: Double
    /// 星星的颜色。
    let starColor: Color

    var body: some View {
        HStack(spacing: 2) {
            ForEach(0..<5) { index in
                Image(systemName: index < Int(self.rating) ? "star.fill" : "star")
                   .foregroundColor(starColor)
            }
        }
    }
}

/// 提供 StarRatingView 的预览。
struct StarRatingView_Previews: PreviewProvider {
    static var previews: some View {
        StarRatingView(rating: 5, starColor: .yellow)
    }
}
