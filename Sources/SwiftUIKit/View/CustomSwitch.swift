import SwiftUI

/// 自定义开关视图，用于在开启和关闭状态之间切换。
struct CustomSwitch: View {
    /// 绑定的布尔值，控制开关的开启或关闭状态。
    @Binding var isOn: Bool
    /// 开关开启时的颜色。
    let onColor: Color
    /// 开关关闭时的颜色。
    let offColor: Color
    /// 开关内圆形的颜色。
    let thumbColor: Color

    var body: some View {
        Button(action: {
            // 点击按钮时切换开关状态
            self.isOn.toggle()
        }) {
            RoundedRectangle(cornerRadius: 16)
               .fill(isOn ? onColor : offColor)
               .frame(width: 48, height: 28)
               .overlay(
                    Circle()
                       .fill(thumbColor)
                       .frame(width: 24, height: 24)
                       .offset(x: isOn ? 10 : -10)
                )
        }
    }
}

/// 提供 CustomSwitch 的预览。
struct CustomSwitch_Previews: PreviewProvider {
    @State static var isSwitchedOn = false
    static var previews: some View {
        CustomSwitch(isOn: $isSwitchedOn, onColor: .blue, offColor: .gray, thumbColor: .white)
    }
}
