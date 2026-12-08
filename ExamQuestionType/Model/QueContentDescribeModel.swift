//
//  QueContentDescribeModel.swift
//  ListenSpeak
//
//  Created by ios on 2024/6/12.
//

import UIKit

class QueContentDescribeModel: NSObject, QueContentModel {

    var cellType: UITableViewCell.Type {
        QueContentDescribeCell.self
    }
    
    var contentInset: UIEdgeInsets = .init(top: 0, left: 18, bottom: 0, right: 18)
    
    var estimatedHeight: CGFloat?
    
    var estimateContentHeight: CGFloat {
        _handleContentAttr.textHeight(textWidth: kScreenWidth - contentInset.left - contentInset.right, withFont: font)
    }
    
    var font: UIFont {
        .systemFont(ofSize: 17)
    }
    
    var handleContentAttr: NSAttributedString {
        _handleContentAttr
    }
    
    private let _handleContentAttr: NSMutableAttributedString
    
    init(attr: NSMutableAttributedString) {
        self._handleContentAttr = attr
    }
    
    convenience init?(html: String, fontSize: CGFloat = 18, baselineOffset: Int = 5) {
        guard let document = try? HTMLDocument(html: html),
              let root = document.body ?? document.root else {
            return nil
        }
        guard let attr = Self.resolve(root, fontSize: fontSize, baselineOffset: baselineOffset) else {
            return nil
        }
        
        self.init(attr: attr)
    }
    static func resolve(_ node: HTMLNode, fontSize: CGFloat = 18, baselineOffset: Int = 5, needsTrailingNewline: Bool = false) -> NSMutableAttributedString? {

        if node.kind == .text || node.kind == .cdata, let text = node.text {
            let attributes: [NSAttributedString.Key: Any] = [
                .font: UIFont.systemFont(ofSize: fontSize),
                .baselineOffset: NSNumber(value: baselineOffset),
                .paragraphStyle: {
                    let paragraphStyle = NSMutableParagraphStyle()
                    paragraphStyle.lineSpacing = 5
                    paragraphStyle.paragraphSpacing = 5
                    return paragraphStyle
                }()
            ]
            return .init(string: text, attributes: attributes)
        } else if node.kind == .element {
            if ["head", "script", "style"].contains(node.name ?? "") { return nil }
            let mAttr = NSMutableAttributedString(string: "")
            // 从后往前判断后面是否还有内容，再按原顺序合并，忽略注释等无输出节点。
            var childAttributes: [NSMutableAttributedString] = []
            var hasFollowingContent = needsTrailingNewline
            for child in node.children.reversed() {
                if let attr = resolve(child, fontSize: fontSize, baselineOffset: baselineOffset,
                                      needsTrailingNewline: hasFollowingContent) {
                    childAttributes.append(attr)
                    if attr.length > 0 {
                        hasFollowingContent = true
                    }
                }
            }
            for attr in childAttributes.reversed() {
                mAttr.append(attr)
            }
            if node.name == "p" {
                if needsTrailingNewline, !mAttr.string.hasSuffix("\n") {
                    mAttr.append(.init(string: "\n"))
                }
            } else if node.name == "blk" {
                mAttr.append(.init(string: "___"))
            } else if node.name == "br" {
                mAttr.append(.init(string: "\n"))
            } else if node.name == "u" {
                if mAttr.string.removeSpace().isEmpty {
                    mAttr.setAttributedString(.init(string: spaceStr))
                    mAttr.addAttribute(.foregroundColor, value: UIColor.clear, range: .init(location: 0, length: mAttr.length))
                }
                mAttr.addAttributes([
                    .underlineStyle: NSNumber(value: NSUnderlineStyle.single.rawValue),
                    .underlineColor: UIColor.black
                ], range: .init(location: 0, length: mAttr.length))
            } else if node.name == "i" || node.name == "em" {
                mAttr.addAttributes([.obliqueness: NSNumber(value: 0.5)
                ], range: .init(location: 0, length: mAttr.length))
            } else if node.name == "b" || node.name == "strong" {
                // 保留子节点上下标已经设置的字号。
                mAttr.enumerateAttribute(.font, in: .init(location: 0, length: mAttr.length)) { value, range, _ in
                    let size = (value as? UIFont)?.pointSize ?? fontSize
                    mAttr.addAttribute(.font, value: UIFont.systemFont(ofSize: size, weight: .bold), range: range)
                }
            } else if node.name == "a" {
                mAttr.addAttributes([
                    .foregroundColor: UIColor(hex: 0x2BF1D1),
                    .underlineStyle: NSNumber(value: NSUnderlineStyle.single.rawValue),
                    .underlineColor: UIColor(hex: 0x2CF1B6)
                ], range: .init(location: 0, length: mAttr.length))
            } else if node.name == "sup" {
                mAttr.addAttributes([
                    .baselineOffset: NSNumber(value: baselineOffset + Int(ceil(fontSize * 1.5))),
                    .font: UIFont.systemFont(ofSize: fontSize * 0.5)
                ], range: .init(location: 0, length: mAttr.length))
            } else if node.name == "sub" {
                mAttr.addAttributes([
                    .font: UIFont.systemFont(ofSize: fontSize * 0.5)
                ], range: .init(location: 0, length: mAttr.length))
            }
            if node.attribute(named: "align") != nil {
                let alignment: NSTextAlignment = switch node.attribute(named: "align")?.lowercased() {
                case "left": .left
                case "center": .center
                case "right": .right
                case "justify": .justified
                default: .natural
                }
                let paragraphStyle = NSMutableParagraphStyle()
                paragraphStyle.lineSpacing = 5
                paragraphStyle.paragraphSpacing = 5
                paragraphStyle.alignment = alignment
                mAttr.addAttribute(.paragraphStyle, value: paragraphStyle, range: .init(location: 0, length: mAttr.length))
            }
            return mAttr
        }
        return nil
    }
}
