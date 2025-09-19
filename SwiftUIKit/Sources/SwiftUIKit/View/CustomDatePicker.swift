import SwiftUI

/// 自定义日期选择器视图，用于选择日期。
struct CustomDatePicker: View {
    /// 绑定的日期值，用于获取用户选择的日期。
    @Binding var selectedDate: Date
    /// 日期选择器的显示模式。
    let displayMode: any DatePickerStyle

    var body: some View {
        AnyView(
            DatePicker(
                "选择日期",
                selection: $selectedDate,
                displayedComponents: [.date]
            )
            .datePickerStyle(displayMode)
            .padding()
        )
    }
}

/// 提供 CustomDatePicker 的预览。
struct CustomDatePicker_Previews: PreviewProvider {
    @State static var selectedDate = Date()
    static var previews: some View {
        CustomDatePicker(selectedDate: $selectedDate, displayMode: .wheel)
    }
}
