import SwiftUI

/// 自定义列表项视图，用于在列表中显示带有标题和副标题的条目。
struct CustomListItem: View {
    /// 列表项的标题。
    let title: String
    /// 列表项的副标题。
    let subtitle: String
    
    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                // 显示标题，使用标题字体样式
                Text(title)
                   .font(.headline)
                // 显示副标题，使用副标题字体样式并设置为灰色
                Text(subtitle)
                   .font(.subheadline)
                   .foregroundColor(.gray)
            }
            // 使内容在水平方向上右对齐
            Spacer()
        }
       .padding()
       .background(Color.white)
       .cornerRadius(8)
    }
}

/// 提供 CustomListItem 的预览。
struct CustomListItem_Previews: PreviewProvider {
    static var previews: some View {
        CustomListItem(title: "示例标题", subtitle: "示例副标题")
    }
}
