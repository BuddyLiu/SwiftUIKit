import SwiftUI

/// 自定义步进器视图，用于增加或减少数值。
struct CustomStepper: View {
    /// 绑定的数值，用于控制步进器的值。
    @Binding var value: Int
    /// 步进器的步长，默认为 1。
    let step: Int
    /// 步进器的最小值。
    let minValue: Int
    /// 步进器的最大值。
    let maxValue: Int

    var body: some View {
        HStack {
            // 减少按钮
            Button(action: {
                if self.value > self.minValue {
                    self.value -= self.step
                }
            }) {
                Text("-")
                   .padding()
                   .background(Color.gray)
                   .foregroundColor(.white)
                   .cornerRadius(8)
            }
            // 显示当前值
            Text("\(value)")
               .padding()
            // 增加按钮
            Button(action: {
                if self.value < self.maxValue {
                    self.value += self.step
                }
            }) {
                Text("+")
                   .padding()
                   .background(Color.gray)
                   .foregroundColor(.white)
                   .cornerRadius(8)
            }
        }
    }
}

/// 提供 CustomStepper 的预览。
struct CustomStepper_Previews: PreviewProvider {
    @State static var currentValue = 5
    static var previews: some View {
        CustomStepper(value: $currentValue, step: 1, minValue: 0, maxValue: 10)
    }
}
