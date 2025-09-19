//
//  SuperText.swift
//  SwiftUIKit
//
//  Created by LiuBo on 2025/5/12.
//


import SwiftUI

// MARK: - SuperText
struct SuperText: View {
    private let content: String
    private var modifiers: [TextModifier] = []
    private var attributedText: AttributedString? = nil

    init(_ content: String) {
        self.content = content
    }

    var body: some View {
        buildFinalText()
    }

    private func buildFinalText() -> Text {
        if #available(iOS 15.0, *), let attributed = attributedText {
            return Text(attributed)
        }

        var text = Text(content)
        modifiers.forEach { modifier in
            text = modifier.apply(to: text)
        }
        return text
    }

    // MARK: - 链式配置方法
    func font(_ font: Font, weight: Font.Weight? = nil) -> Self {
        mutatingCopy { $0.modifiers.append(.font(font: font, weight: weight)) }
    }

    func styled(_ style: TextStyle) -> Self {
        mutatingCopy { $0.modifiers.append(.style(style)) }
    }

    func kerning(_ value: CGFloat) -> Self {
        mutatingCopy { $0.modifiers.append(.kerning(value)) }
    }

    func markdown() -> Self {
        mutatingCopy { $0.modifiers.append(.markdown) }
    }

    func accessibility(_ label: String) -> Self {
        mutatingCopy { $0.modifiers.append(.accessibility(label)) }
    }

    func custom(_ modifier: @escaping (Text) -> Text) -> Self {
        mutatingCopy { $0.modifiers.append(.custom(modifier)) }
    }

    @available(iOS 15.0, *)
    func attributedText(_ value: AttributedString) -> Self {
        mutatingCopy { $0.attributedText = value }
    }

    private func mutatingCopy(_ update: (inout SuperText) -> Void) -> SuperText {
        var copy = self
        update(&copy)
        return copy
    }
}

// MARK: - TextModifier
private enum TextModifier {
    case font(font: Font, weight: Font.Weight?)
    case style(TextStyle)
    case kerning(CGFloat)
    case markdown
    case accessibility(String)
    case custom((Text) -> Text)

    func apply(to text: Text) -> Text {
        switch self {
        case .font(let font, let weight):
            var modified = text.font(font)
            if let weight = weight {
                modified = modified.fontWeight(weight)
            }
            return modified

        case .style(let style):
            return style.apply(to: text)

        case .kerning(let value):
            return text.kerning(value)
            
        case .markdown:
            return text // Markdown 支持已由 AttributedString 处理

        case .accessibility(let label):
            return text.accessibilityLabel(label)

        case .custom(let modifier):
            return modifier(text)
        }
    }
}

// MARK: - TextStyle
struct TextStyle {
    var font: Font? = nil
    var foregroundColor: Color = .primary
    var isBold: Bool = false
    var isItalic: Bool = false
    var underline: (isActive: Bool, color: Color?) = (false, nil)
    var strikethrough: (isActive: Bool, color: Color?) = (false, nil)
    var baselineOffset: CGFloat = 0

    static let warning = TextStyle(foregroundColor: .orange, isBold: true)
    static let success = TextStyle(foregroundColor: .green, isBold: false)

    func apply(to text: Text) -> Text {
        var modified = text

        if let font = font {
            modified = modified.font(font)
        }

        modified = modified.foregroundColor(foregroundColor)
            .bold(isBold)
            .italic(isItalic)
            .baselineOffset(baselineOffset)

        if underline.isActive {
            modified = modified.underline(underline.isActive, color: underline.color)
        }

        if strikethrough.isActive {
            modified = modified.strikethrough(strikethrough.isActive, color: strikethrough.color)
        }

        return modified
    }
}

// MARK: - SuperTextGroup 支持
struct SuperTextGroup: View {
    private let texts: [SuperText]

    init(@SuperTextGroupBuilder _ content: () -> [SuperText]) {
        self.texts = content()
    }

    var body: some View {
        texts
            .map { $0.body as? Text ?? Text("") }
            .reduce(Text(""), +)
    }
}

@resultBuilder
struct SuperTextGroupBuilder {
    static func buildBlock(_ components: SuperText...) -> [SuperText] {
        components
    }
}

// MARK: - Font Weight Helpers
private extension Text {
    func bold(_ isBold: Bool) -> Text {
        isBold ? self.bold() : self
    }
    func italic(_ isItalic: Bool) -> Text {
        isItalic ? self.italic() : self
    }
}

// MARK: - 主题支持
struct SuperTextTheme {
    var defaultStyle: TextStyle = TextStyle()
    var mode: Mode = .standard

    enum Mode {
        case standard, elder
    }

    static var current = SuperTextTheme()

    static func update(_ update: (inout SuperTextTheme) -> Void) {
        update(&current)
    }
}

extension TextStyle {
    static func adaptive(for mode: SuperTextTheme.Mode) -> TextStyle {
        switch mode {
        case .standard:
            return .init(font: .body, foregroundColor: .primary)
        case .elder:
            return .init(font: .title2, foregroundColor: .blue)
        }
    }
}

#Preview {
    SuperText("Hello, SwiftUI!")
        .font(.title, weight: .bold)
        .kerning(1.5)
        .styled(.warning)
    
    SuperTextGroup {
        SuperText("你好，").styled(.adaptive(for: .elder))
        SuperText("世界！").styled(.success)
    }
}
