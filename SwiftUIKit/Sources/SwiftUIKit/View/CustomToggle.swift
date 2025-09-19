import SwiftUI

/// 自定义开关视图，带有自定义样式。
struct CustomToggle: View {
    /// 绑定的布尔值，用于控制开关的状态。
    @Binding var isOn: Bool
    /// 开关开启时的颜色。
    let onColor: Color
    /// 开关关闭时的颜色。
    let offColor: Color

    var body: some View {
        Button(action: {
            self.isOn.toggle()
        }) {
            RoundedRectangle(cornerRadius: 16)
               .fill(isOn ? onColor : offColor)
               .frame(width: 48, height: 28)
               .overlay(
                    Circle()
                       .fill(Color.white)
                       .frame(width: 24, height: 24)
                       .offset(x: isOn ? 10 : -10)
                )
        }
    }
}

/// 提供 CustomToggle 的预览。
struct CustomToggle_Previews: PreviewProvider {
    @State static var isSwitchedOn = false
    static var previews: some View {
        CustomToggle(isOn: $isSwitchedOn, onColor: .blue, offColor: .gray)
    }
}
