//
//  CustomText.swift
//  SwiftUIKit
//
//  Created by LiuBo on 2025/5/22.
//


import SwiftUI

// MARK: - 预设文本样式枚举
enum CustomTextStyle {
    case largeTitle     // 大标题
    case title          // 标准标题
    case subtitle       // 副标题
    case body           // 标准正文
    case emphasis       // 强调正文
    case secondary      // 次要文本
    case button         // 按钮文字
    case link           // 超链接
    case success        // 成功状态
    case warning        // 警告状态
    case error          // 错误状态
    case info           // 信息提示
    case caption        // 常规说明
    case footnote       // 脚注说明
    case custom         // 完全自定义
}

// MARK: - 自适应颜色系统
struct AdaptiveColor {
    let light: Color
    let dark: Color
    
    func value(for colorScheme: ColorScheme) -> Color {
        colorScheme == .dark ? dark : light
    }
}

extension Color {
    // 状态颜色
    static let successColor = AdaptiveColor(
        light: Color(hex: "#34C759"),
        dark: Color(hex: "#30D158")
    )
    static let warningColor = AdaptiveColor(
        light: Color(hex: "#FF9500"),
        dark: Color(hex: "#FF9F0A")
    )
    static let errorColor = AdaptiveColor(
        light: Color(hex: "#FF3B30"),
        dark: Color(hex: "#FF453A")
    )
    static let infoColor = AdaptiveColor(
        light: Color(hex: "#007AFF"),
        dark: Color(hex: "#0A84FF")
    )
    
    // 辅助颜色
    static let secondaryTextColor = AdaptiveColor(
        light: .gray,
        dark: .gray.opacity(0.8)
    )
    
    // Hex初始化
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (1, 1, 1, 0)
        }
        
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}

// MARK: - 自定义文本组件
struct CustomText: View {
    // 基本属性
    private let content: String
    private let style: CustomTextStyle
    private let customFont: Font?
    private let customColor: Color?
    private let customWeight: Font.Weight?
    private let lineLimit: Int?
    private let alignment: TextAlignment
    
    // 环境属性
    @Environment(\.colorScheme) private var colorScheme
    @Environment(\.sizeCategory) private var sizeCategory
    
    // 初始化方法
    init(_ content: String,
         style: CustomTextStyle = .body,
         font: Font? = nil,
         color: Color? = nil,
         weight: Font.Weight? = nil,
         lineLimit: Int? = nil,
         alignment: TextAlignment = .leading) {
        
        self.content = content
        self.style = style
        self.customFont = font
        self.customColor = color
        self.customWeight = weight
        self.lineLimit = lineLimit
        self.alignment = alignment
    }
    
    var body: some View {
        Text(content)
            .font(resolvedFont)
            .fontWeight(resolvedWeight)
            .foregroundColor(resolvedColor)
            .lineLimit(lineLimit)
            .multilineTextAlignment(alignment)
            .dynamicTypeSize(dynamicTypeSize)
    }
    
    // MARK: - 样式解析逻辑
    private var resolvedFont: Font {
        if let customFont = customFont { return customFont }
        
        switch style {
        case .largeTitle: return .largeTitle
        case .title: return .title
        case .subtitle: return .title3
        case .body: return .body
        case .emphasis: return .body
        case .secondary: return .subheadline
        case .button: return .callout
        case .link: return .body
        case .success, .error, .warning, .info: return .subheadline
        case .caption: return .caption
        case .footnote: return .footnote
        case .custom: return .body
        }
    }
    
    private var resolvedColor: Color {
        if let customColor = customColor { return customColor }
        
        let adaptiveColor: Color = {
            switch style {
            case .largeTitle, .title: return .primary
            case .subtitle: return .secondary
            case .body: return .primary
            case .emphasis: return .primary
            case .secondary: return .secondaryTextColor.value(for: colorScheme)
            case .button: return .accentColor
            case .link: return .accentColor
            case .success: return .successColor.value(for: colorScheme)
            case .warning: return .warningColor.value(for: colorScheme)
            case .error: return .errorColor.value(for: colorScheme)
            case .info: return .infoColor.value(for: colorScheme)
            case .caption: return .secondaryTextColor.value(for: colorScheme)
            case .footnote: return .secondaryTextColor.value(for: colorScheme).opacity(0.8)
            case .custom: return .primary
            }
        }()
        
        return adaptiveColor
    }
    
    private var resolvedWeight: Font.Weight? {
        if let customWeight = customWeight { return customWeight }
        
        switch style {
        case .largeTitle: return .bold
        case .title: return .semibold
        case .subtitle: return .medium
        case .body: return .regular
        case .emphasis: return .semibold
        case .secondary: return .light
        case .button: return .medium
        case .link: return .regular
        case .success: return .medium
        case .warning: return .semibold
        case .error: return .heavy
        case .info: return .medium
        case .caption: return .light
        case .footnote: return .ultraLight
        case .custom: return nil
        }
    }
    
    // MARK: - 动态类型处理
    private var dynamicTypeSize: DynamicTypeSize {
        let baseSize = sizeCategory.dynamicTypeSize
        
        switch style {
        case .caption, .footnote:
            return baseSize.clamped(to: .xSmall...(.medium))
        case .button, .link:
            return baseSize.clamped(to: .small...(.accessibility1))
        default:
            return baseSize
        }
    }
}

// MARK: - 辅助扩展
extension ContentSizeCategory {
    var dynamicTypeSize: DynamicTypeSize {
        switch self {
        case .extraSmall: return .xSmall
        case .small: return .small
        case .medium: return .medium
        case .large: return .large
        case .extraLarge: return .xLarge
        case .extraExtraLarge: return .xxLarge
        case .extraExtraExtraLarge: return .xxxLarge
        case .accessibilityMedium: return .accessibility1
        case .accessibilityLarge: return .accessibility2
        case .accessibilityExtraLarge: return .accessibility3
        case .accessibilityExtraExtraLarge: return .accessibility4
        case .accessibilityExtraExtraExtraLarge: return .accessibility5
        @unknown default: return .large
        }
    }
}

extension DynamicTypeSize {
    func clamped(to range: ClosedRange<DynamicTypeSize>) -> DynamicTypeSize {
        if self < range.lowerBound {
            return range.lowerBound
        } else if self > range.upperBound {
            return range.upperBound
        }
        return self
    }
}

// MARK: - 使用示例
public struct CustomTextContentView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 30) {
                // 标题系列
                CustomText("大标题样式", style: .largeTitle)
                CustomText("标准标题", style: .title)
                CustomText("副标题示例", style: .subtitle)
                
                // 正文系列
                CustomText("普通正文文本", style: .body)
                CustomText("强调文本", style: .emphasis)
                CustomText("次要说明文字", style: .secondary)
                
                // 交互元素
                CustomText("立即购买", style: .button)
                CustomText("查看详情", style: .link)
                
                // 状态提示
                Group {
                    CustomText("操作成功", style: .success)
                    CustomText("系统警告", style: .warning)
                    CustomText("发生错误", style: .error)
                    CustomText("信息提示", style: .info)
                }
                
                // 辅助说明
                CustomText("图片说明文字", style: .caption)
                CustomText("页面脚注说明", style: .footnote)
                
                // 自定义样式
                CustomText("自定义颜色文字",
                          style: .custom,
                          color: .purple)
                CustomText("自定义字体文本",
                          font: .system(.title, design: .rounded),
                          weight: .black)
                
                // 动态类型测试
                CustomText("动态字体文本（尝试在系统设置中调整字体大小）",
                          style: .body,
                          alignment: .center)
            }
            .padding()
        }
    }
}

// MARK: - 实时预览
#Preview {
    Group {
        CustomTextContentView()
            .preferredColorScheme(.light)
        
        CustomTextContentView()
            .preferredColorScheme(.dark)
            .previewDisplayName("Dark Mode")
        
        CustomTextContentView()
            .environment(\.sizeCategory, .accessibilityExtraLarge)
            .previewDisplayName("Large Text")
    }
}
