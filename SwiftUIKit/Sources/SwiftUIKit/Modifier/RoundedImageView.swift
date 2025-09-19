import SwiftUI

/// 自定义圆角图片视图，用于显示带有圆角的图片。
struct RoundedImageView: View {
    /// 要显示的图片。
    let image: Image
    /// 圆角半径。
    let cornerRadius: CGFloat

    var body: some View {
        image
           .resizable()
           .aspectRatio(contentMode: .fill)
           .frame(width: 100, height: 100)
           .clipShape(RoundedRectangle(cornerRadius: cornerRadius))
    }
}

/// 提供 RoundedImageView 的预览。
struct RoundedImageView_Previews: PreviewProvider {
    static var previews: some View {
        RoundedImageView(image: Image(systemName: "photo"), cornerRadius: 10)
    }
}
