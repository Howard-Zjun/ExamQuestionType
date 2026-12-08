//
//  QueContentFillBlankModel.swift
//  ListenSpeak
//
//  Created by ios on 2024/6/13.
//

import UIKit

let snFillBlankURLPrefix = "blank"

let snSeparate = ":"

let spaceStr = "⌘⌘⌘"

class QueContentFillBlankModel: NSObject, QueContentModel {

    var cellType: UITableViewCell.Type {
        QueContentFillBlankCell.self
    }
    
    var contentInset: UIEdgeInsets = .init(top: 5, left: 18, bottom: 0, right: 18)
    
    var estimatedHeight: CGFloat?

    var estimateContentHeight: CGFloat {
        resultAttributed.textHeight(textWidth: kScreenWidth - contentInset.left - contentInset.right)
    }
    
    let question: QuestionNode
    
    var fillBlankAttrArr: [NSMutableAttributedString]
    
    var allAttrArr: [NSMutableAttributedString]
    
    var resultAttributed: NSMutableAttributedString
    
    lazy var paragraphStyle: NSParagraphStyle = {
        let paragraphStyle = NSMutableParagraphStyle()
        paragraphStyle.lineSpacing = 5
        paragraphStyle.paragraphSpacing = 5
        return paragraphStyle
    }()
    
    weak var delegate: QueContentModelDelegate?
    
    let baselineOffset = 5
    
    let fontSize = 18.0
    
    let isResult: Bool

    var focunsIndex: Int? {
        didSet {
            if let focunsIndex = oldValue, focunsIndex < fillBlankAttrArr.count {
                if getAnswer(index: focunsIndex) == nil {
                    let newFillBlankStr = NSMutableAttributedString.emptyFillBlankAttrWithIcon(index: focunsIndex, baselineOffset: baselineOffset)
                    let oldFillBlankStr = fillBlankAttrArr[focunsIndex]
                    let itemInAllIndex = (allAttrArr as NSArray).index(of: oldFillBlankStr)
                    fillBlankAttrArr[focunsIndex] = newFillBlankStr
                    allAttrArr[itemInAllIndex] = newFillBlankStr
                }
                fillBlankAttrArr[focunsIndex].addAttribute(.underlineColor, value: UIColor.black, range: .init(location: 0, length: fillBlankAttrArr[focunsIndex].length))
            }
            if let focunsIndex = focunsIndex, focunsIndex < fillBlankAttrArr.count  {
                if getAnswer(index: focunsIndex) == nil {
                    fillBlankAttrArr[focunsIndex].replaceCharacters(in: .init(location: fillBlankAttrArr[focunsIndex].length / 2, length: 1), with: "⌘")
                }
                fillBlankAttrArr[focunsIndex].addAttribute(.underlineColor, value: UIColor(hex: 0x2F81FB), range: .init(location: 0, length: fillBlankAttrArr[focunsIndex].length))
            }
            makeResultAttr()
            delegate?.contentDidChange(model: self)
        }
    }
    
    
    convenience init?(question: QuestionNode, isResult: Bool = false, inFillBlank: Int = 0) {
        let no = Tool.noHandle(no: question.no)
        let content = question.content ?? ""
        let html = no + content
        guard question.type == .FillBlank && !html.isEmpty else {
            return nil
        }
        
        self.init(question: question, isResult: isResult)
        
        var userAnswers: [String] = []
        var correctAnswers: [String]?
        if question.isNormal {
            userAnswers = question.userAnswers
            correctAnswers = question.correctAnswers
        } else {
            userAnswers = question.subquestions?.map({ $0.userAnswers.first ?? "" }) ?? []
            correctAnswers = question.subquestions?.map({ $0.correctAnswers?.first ?? "" })
        }
        
        if isResult {
            resolverResult(html: html, userAnswers: userAnswers, correctAnswers: correctAnswers ?? [])
        } else {
            resolver(html: html, userAnswers: userAnswers)
        }
        
        // 去掉末尾换行
        while let last = allAttrArr.last, last.string.hasSuffix("\n") {
            last.replaceCharacters(in: .init(location: last.length - 1, length: 1), with: "")
            if last.string.isEmpty {
                allAttrArr.removeLast()
            }
        }
        
        makeResultAttr()
    }
    
    init(question: QuestionNode, isResult: Bool) {
        self.allAttrArr = []
        self.fillBlankAttrArr = []
        self.resultAttributed = .init()
        self.question = question
        self.isResult = isResult
    }
    
    func setAnswer(text: String) {
        updateAttributed(text: text)
        updateStoreData(text: text)
        delegate?.contentDidChange(model: self)
    }
    
    func getAnswer(index: Int) -> String? {
        if question.isNormal {
            if index >= question.userAnswers.count {
                return nil
            }
            if !question.userAnswers[index].isEmpty {
                return question.userAnswers[index]
            }
        } else {
            if let qst = question.subquestions?[index] {
                if qst.userAnswers.count <= 0 {
                    return nil
                }
                if !qst.userAnswers[0].isEmpty {
                    return qst.userAnswers[0]
                }
            }
        }
        return nil
    }
    
    private func updateAttributed(text: String) {
        guard let index = focunsIndex else {
            print("\(NSStringFromClass(Self.self)) \(#function): 未选择填空")
            return
        }
        let newFillBlank: NSMutableAttributedString!
        var text = text
        if text.isEmpty { // 若是没有内容则变为空的内容
            text = spaceStr
            newFillBlank = .emptyFillBlankAttr(index: index, baselineOffset: baselineOffset)
            newFillBlank.addAttribute(.underlineColor, value: UIColor(hex: 0x2F81FB), range: .init(location: 0, length: newFillBlank.length))
        } else {
            newFillBlank = text.fillBlankAttr(font: .systemFont(ofSize: fontSize), link: "\(snFillBlankURLPrefix)\(snSeparate)\(index)", underlineColor: .init(hex: 0x2F81FB),  baselineOffset: baselineOffset)
        }
        
        let oldFillBlank = fillBlankAttrArr[index]
        let fillBlankIndex = (allAttrArr as NSArray).index(of: oldFillBlank)
        fillBlankAttrArr[index] = newFillBlank
        allAttrArr[fillBlankIndex] = newFillBlank
        
        makeResultAttr()
    }
    
    private func updateStoreData(text: String) {
        guard let index = focunsIndex else {
            print("\(NSStringFromClass(Self.self)) \(#function): 未选择填空")
            return
        }
        if question.isNormal {
            while question.userAnswers.count <= index {
                question.userAnswers.append("")
            }
            question.userAnswers[index] = text
        } else {
            if let qst = question.subquestions?[index] {
                while qst.userAnswers.count <= 0 {
                    qst.userAnswers.append("")
                }
                qst.userAnswers[0] = text
            }
        }
    }
    
    func makeResultAttr() {
        let resultAttributed = NSMutableAttributedString()
        for itemAttrStr in allAttrArr {
            resultAttributed.append(itemAttrStr)
        }
//        resultAttributed.addAttribute(.baselineOffset, value: NSNumber(value: 5), range: .init(location: 0, length: resultAttributed.length))
        resultAttributed.addAttribute(.paragraphStyle, value: paragraphStyle, range: .init(location: 0, length: resultAttributed.length))
        self.resultAttributed = resultAttributed
    }
    
    @discardableResult
    func resolver(html: String, userAnswers: [String]) -> [NSMutableAttributedString] {
        resolveHTML(html: html, userAnswers: userAnswers, correctAnswers: nil)
    }

    /// 两种模式共用节点遍历；nil 表示作答模式，空数组仍表示结果模式。
    private func resolveHTML(html: String, userAnswers: [String], correctAnswers: [String]?) -> [NSMutableAttributedString] {
        guard !html.isEmpty,
              let document = try? HTMLDocument(html: "<div>\(html)</div>"),
              let root = document.body ?? document.root else { return [] }
        // 包裹片段，避免 libxml2 将题号等段落外文本补成独立 p。
        return resolve(root, userAnswers: userAnswers, correctAnswers: correctAnswers)
    }

    private func resolve(_ node: HTMLNode, userAnswers: [String], correctAnswers: [String]?) -> [NSMutableAttributedString] {
        if node.kind == .text || node.kind == .cdata {
            guard let text = node.text, !text.isEmpty else { return [] }
            let attr = NSMutableAttributedString(string: text, attributes: [
                .font: UIFont.systemFont(ofSize: fontSize),
                .baselineOffset: NSNumber(value: baselineOffset)
            ])
            allAttrArr.append(attr)
            return [attr]
        }
        guard node.kind == .element else { return [] }

        switch node.name {
        case "head", "script", "style":
            return []
        case "blk":
            let index = fillBlankAttrArr.count
            if let correctAnswers = correctAnswers {
                resolverResultBLK(fillBlankIndex: index, userAnswers: userAnswers, correctAnswers: correctAnswers)
            } else {
                resolverBLK(fillBlankIndex: index, userAnswers: userAnswers)
            }
            return []
        case "img":
            resolverIMG(node: node)
            return []
        case "br":
            let attr = NSMutableAttributedString(string: "\n", attributes: [.font: UIFont.systemFont(ofSize: fontSize)])
            allAttrArr.append(attr)
            return [attr]
        default: break
        }

        var ret: [NSMutableAttributedString] = []
        for child in node.children {
            ret += resolve(child, userAnswers: userAnswers, correctAnswers: correctAnswers)
        }
        // 保留原先 p 的换行行为，以及只给普通文本应用标签样式的规则。
        if node.name == "p" {
            allAttrArr.append(.init(string: "\n", attributes: [.font: UIFont.systemFont(ofSize: fontSize)]))
        }
        var attributes: [NSAttributedString.Key: Any] = [:]
        switch node.name {
        case "u":
            attributes = [
                .underlineStyle: NSNumber(value: NSUnderlineStyle.single.rawValue),
                .underlineColor: UIColor.black
            ]
        case "i", "em":
            attributes[.obliqueness] = NSNumber(value: 0.5)
        case "b", "strong":
            attributes[.font] = UIFont.systemFont(ofSize: fontSize, weight: .bold)
        case "a":
            attributes = [
                .foregroundColor: UIColor(hex: 0x2BF1D1),
                .underlineStyle: NSNumber(value: NSUnderlineStyle.single.rawValue),
                .underlineColor: UIColor(hex: 0x2CF1B6)
            ]
        case "sup":
            attributes = [
                .font: UIFont.systemFont(ofSize: fontSize * 0.5),
                .baselineOffset: NSNumber(value: baselineOffset + Int(ceil(fontSize * 1.5)))
            ]
        case "sub":
            attributes[.font] = UIFont.systemFont(ofSize: fontSize * 0.5)
        default: break
        }
        for attr in ret {
            attr.addAttributes(attributes, range: .init(location: 0, length: attr.length))
        }
        return ret
    }

    func resolverBLK(fillBlankIndex: Int, userAnswers: [String]) {
        var enterStr = spaceStr
        var haveAnswer = false
        if fillBlankIndex < userAnswers.count, !userAnswers[fillBlankIndex].isEmpty {
            enterStr = userAnswers[fillBlankIndex]
            haveAnswer = true
        }
        
        let fillBlankAttrStr: NSMutableAttributedString!
        if haveAnswer {
            fillBlankAttrStr = enterStr.fillBlankAttr(font: .systemFont(ofSize: fontSize), link: "\(snFillBlankURLPrefix)\(snSeparate)\(fillBlankIndex)", baselineOffset: baselineOffset)
        } else {
            fillBlankAttrStr = .emptyFillBlankAttrWithIcon(index: fillBlankIndex, baselineOffset: baselineOffset)
        }
        fillBlankAttrArr.append(fillBlankAttrStr)
        allAttrArr.append(fillBlankAttrStr)
    }
    
    private func resolverIMG(node: HTMLNode) {
        if let src = node.attribute(named: "src"), let url = URL(string: src) {
            let width = node.attribute(named: "width").flatMap { Float($0) }.map { CGFloat($0) }
            let height = node.attribute(named: "height").flatMap { Float($0) }.map { CGFloat($0) }
            let imgModel = QueContentImgModel.ImgModel(src: url, width: width, height: height)

            allAttrArr.append(.init(string: "\n", attributes: [
                .font : UIFont.systemFont(ofSize: fontSize),
            ]))

            allAttrArr.append(.init()) // 占位
            let index = allAttrArr.count - 1

            SDWebImageManager.shared.loadImage(with: imgModel.src, progress: nil) { [weak self] img, data, _, _, _, url in
                print("\(NSStringFromClass(Self.self)) \(#function) 线程: \(Thread.current) 图片链接: \(String(describing: url)) 替换下标: \(index)")
                guard let self = self, let img = img else { return }
                let attachment = NSTextAttachment(image: img)
                var width = imgModel.width ?? img.size.width
                var height = imgModel.height ?? img.size.height
                if width > kScreenWidth - 40 {
                    height = (kScreenWidth - 40) / width * height
                    width = kScreenWidth - 40
                }
                attachment.bounds = .init(x: 0, y: 0, width: width, height: height)

                let imgAttr = NSMutableAttributedString(attachment: attachment)

                allAttrArr[index] = imgAttr
                makeResultAttr()

                delegate?.contentDidChange(model: self)
            }
        }
    }
    
    @discardableResult
    func resolverResult(html: String, userAnswers: [String], correctAnswers: [String]) -> [NSMutableAttributedString] {
        resolveHTML(html: html, userAnswers: userAnswers, correctAnswers: correctAnswers)
    }
    
    func resolverResultBLK(fillBlankIndex: Int, userAnswers: [String], correctAnswers: [String]) {
        var enterStr = spaceStr
        var haveAnswer = false
        if fillBlankIndex < userAnswers.count, !userAnswers[fillBlankIndex].isEmpty {
            enterStr = userAnswers[fillBlankIndex]
            haveAnswer = true
        }
        
        let fillBlankAttrStr: NSMutableAttributedString!
        if haveAnswer {
            fillBlankAttrStr = enterStr.fillBlankAttr(font: .systemFont(ofSize: fontSize), link: "\(snFillBlankURLPrefix)\(snSeparate)\(fillBlankIndex)", baselineOffset: baselineOffset)
        } else {
            fillBlankAttrStr = .emptyFillBlankAttr(index: fillBlankIndex, baselineOffset: baselineOffset)
        }
        
        var imgStr = "wrong_img"
        if haveAnswer, fillBlankIndex < correctAnswers.count {
            let correctAnswer = correctAnswers[fillBlankIndex]
            imgStr = enterStr.removeSpace() == correctAnswer.removeSpace() ? "right_img" : "wrong_img"
        }
        let attachment = NSTextAttachment()
        attachment.image = .init(named: imgStr)
        attachment.bounds = .init(x: 0, y: 0, width: 20, height: 20)
        fillBlankAttrStr.append(.init(attachment: attachment))
        
        fillBlankAttrArr.append(fillBlankAttrStr)
        allAttrArr.append(fillBlankAttrStr)
    }
}
