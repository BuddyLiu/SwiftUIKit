import SwiftUI
import Kingfisher

/// 自定义圆角图片视图，用于显示带有圆角的图片。
struct RoundedImageView: View {
    /// 图片URL
    let url: URL?
    /// 圆角半径
    let cornerRadius: CGFloat
    /// 占位图
    let placeholder: Image
    
    /// 初始化方法
    init(url: URL?, 
         cornerRadius: CGFloat = 10, 
         placeholder: Image = Image(systemName: "photo")) {
        self.url = url
        self.cornerRadius = cornerRadius
        self.placeholder = placeholder
    }
    
    var body: some View {
        KFImage(url)
           .placeholder {
               placeholder
                   .resizable()
                   .aspectRatio(contentMode: .fill)
           }
           .resizable()
           .aspectRatio(contentMode: .fill)
           .frame(width: 100, height: 100)
           .clipShape(RoundedRectangle(cornerRadius: cornerRadius))
    }
}

/// 提供 RoundedImageView 的预览。
struct RoundedImageView_Previews: PreviewProvider {
    static var previews: some View {
        RoundedImageView(url: URL(string: "https://example.com/image.jpg"), 
                       cornerRadius: 10)
    }
}