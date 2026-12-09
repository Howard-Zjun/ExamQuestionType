//
//  NSAttributedString+Extension.swift
//  ExamQuestionType
//
//  Created by Howard-Zjun on 2026/12/9.
//

import UIKit

extension NSAttributedString {
    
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
}
