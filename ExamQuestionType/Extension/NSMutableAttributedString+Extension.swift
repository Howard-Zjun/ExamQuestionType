import UIKit

extension NSMutableAttributedString {
       
    func textHeight(textWidth: CGFloat, withFont: UIFont) -> CGFloat {
        if let tmp = self.mutableCopy() as? NSMutableAttributedString {
            tmp.setAttributes([.font : withFont], range: .init(location: 0, length: tmp.length))
            return tmp.textHeight(textWidth: textWidth)
        } else {
            return textHeight(textWidth: textWidth)
        }
    }
    
    func textHeight(textWidth: CGFloat) -> CGFloat {
        self.boundingRect(with: .init(width: textWidth, height: 2000), options: [.usesFontLeading, .usesLineFragmentOrigin], context: nil).size.height
    }
    
    static func emptyFillBlankAttrWithIcon(index: Int, paragraphStyle: NSParagraphStyle? = nil, baselineOffset: Int? = nil) -> NSMutableAttributedString {
        // 只能逐个添加，使用 addAttribute 添加附件没有效果
        let ret = NSMutableAttributedString()
        ret.append(.init(string: "⌘"))
        
        let attachment = NSTextAttachment(image: .init(named: "blank_icon_edit")!)
        attachment.bounds = .init(x: 0, y: 0, width: 18, height: 18)
        ret.append(.init(attachment: attachment))
        
        ret.append(.init(string: "⌘"))
        
        ret.addAttributes([
            .underlineStyle : NSNumber(value: NSUnderlineStyle.single.rawValue),
            .underlineColor : UIColor.black,
            .link : "\(snFillBlankURLPrefix)\(snSeparate)\(index)",
            .font : UIFont.systemFont(ofSize: 18),
            .foregroundColor : UIColor.clear,
        ], range: .init(location: 0, length: ret.length))
        
        if let paragraphStyle = paragraphStyle {
            ret.addAttribute(.paragraphStyle, value: paragraphStyle, range: .init(location: 0, length: ret.length))
        }
        
        if let baselineOffset = baselineOffset {
            ret.addAttribute(.baselineOffset, value: NSNumber(value: baselineOffset), range: .init(location: 0, length: ret.length))
        }
        return ret
    }
    
    static func emptyFillBlankAttr(index: Int, paragraphStyle: NSParagraphStyle? = nil, baselineOffset: Int? = nil) -> NSMutableAttributedString {
        // 只能逐个添加，使用 addAttribute 添加附件没有效果
        let ret = NSMutableAttributedString()
        ret.append(.init(string: "⌘"))
        
        ret.append(.init(string: "⌘"))
        
        ret.append(.init(string: "⌘"))
        
        ret.addAttributes([
            .underlineStyle : NSNumber(value: NSUnderlineStyle.single.rawValue),
            .underlineColor : UIColor.black,
            .link : "\(snFillBlankURLPrefix)\(snSeparate)\(index)",
            .font : UIFont.systemFont(ofSize: 18),
            .foregroundColor : UIColor.clear,
        ], range: .init(location: 0, length: ret.length))
        
        if let paragraphStyle = paragraphStyle {
            ret.addAttribute(.paragraphStyle, value: paragraphStyle, range: .init(location: 0, length: ret.length))
        }
        
        if let baselineOffset = baselineOffset {
            ret.addAttribute(.baselineOffset, value: NSNumber(value: baselineOffset), range: .init(location: 0, length: ret.length))
        }
        return ret
    }
}

