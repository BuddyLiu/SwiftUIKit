import SwiftUI

/// 自定义按钮视图，带有点击动画效果。
struct CustomButton<Label: View>: View {
    /// 按钮点击时执行的操作。
    let action: () -> Void
    /// 按钮的标签视图。
    let label: Label

    init(action: @escaping () -> Void, @ViewBuilder label: () -> Label) {
        self.action = action
        self.label = label()
    }

    var body: some View {
        Button(action: action) {
            label
        }
       .padding()
       .background(Color.blue)
       .foregroundColor(.white)
       .cornerRadius(8)
       .scaleEffect(isPressed ? 0.95 : 1)
       .animation(.easeInOut(duration: 0.1))
       .gesture(
            LongPressGesture(minimumDuration: 0)
               .onChanged { _ in
                    isPressed = true
                }
               .onEnded { _ in
                    isPressed = false
                }
        )
    }

    @State private var isPressed = false
}

/// 提供 CustomButton 的预览。
struct CustomButton_Previews: PreviewProvider {
    static var previews: some View {
        CustomButton(action: {
            print("Button tapped")
        }) {
            Text("自定义按钮")
        }
    }
}
