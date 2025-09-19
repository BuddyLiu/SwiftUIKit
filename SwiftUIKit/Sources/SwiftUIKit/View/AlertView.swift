import SwiftUI

/// 自定义警告视图，用于显示带有标题、消息和确认按钮的警告框。
struct AlertView: View {
    /// 警告框的标题。
    let title: String
    /// 警告框的消息内容。
    let message: String
    /// 控制警告框显示与隐藏的绑定变量。
    @Binding var isPresented: Bool
    
    var body: some View {
        VStack {
            // 显示警告框的标题，使用标题字体样式
            Text(title)
               .font(.headline)
            // 显示警告框的消息内容，并设置内边距
            Text(message)
               .padding()
            // 确认按钮，点击后隐藏警告框
            Button("OK") {
                isPresented = false
            }
        }
       .padding()
       .background(Color.white)
       .cornerRadius(8)
       .shadow(radius: 10)
       .frame(maxWidth: .infinity, maxHeight: .infinity)
       .background(Color.black.opacity(0.4))
       .edgesIgnoringSafeArea(.all)
       .opacity(isPresented ? 1 : 0)
       .animation(.easeInOut)
    }
}

/// 提供 AlertView 的预览。
struct AlertView_Previews: PreviewProvider {
    @State static var isPresented = true
    static var previews: some View {
        AlertView(title: "警告", message: "这是一个警告消息", isPresented: $isPresented)
    }
}
