//
//  QueContentImgModel.swift
//  ListenSpeak
//
//  Created by ios on 2024/6/12.
//

import UIKit

class QueContentImgModel: NSObject, QueContentModel {

    var cellType: UITableViewCell.Type {
        QueContentImgCell.self
    }
    
    var contentInset: UIEdgeInsets = .init(top: 0, left: 18, bottom: 0, right: 18)
    
    var estimatedHeight: CGFloat?

    let imageModel: ImgModel
    
    init(model: ImgModel) {
        self.imageModel = model
    }
    
    convenience init?(html: String) {
        guard let model = ImgModel.load(html: html)?.first else {
            return nil
        }
        self.init(model: model)
    }
    
    convenience init?(question: QuestionNode) {
        guard let content = question.content else {
            return nil
        }
        self.init(html: content)
    }
}

extension QueContentImgModel {
    
    class ImgModel {
        
        let src :URL
        
        let width: CGFloat?
        
        let height: CGFloat?
        
        init(src: URL, width: CGFloat? = nil, height: CGFloat? = nil) {
            self.src = src
            self.width = width
            self.height = height
        }
        
        static func load(html: String) -> [ImgModel]? {
            guard let document = try? HTMLDocument(html: html), let root = document.body ?? document.root else {
                return nil
            }
            var ret: [ImgModel] = []
            for node in root.allMatchNode(tagName: "img") {
                if let src = node.attribute(named: "src"), let url = URL(string: src) {
                    let width: CGFloat? = if let tmpWidth = node.attribute(named: "width") {
                        CGFloat(Float(tmpWidth)!)
                    } else {
                        nil
                    }
                    let height: CGFloat? = if let tmpHeight = node.attribute(named: "height") {
                        CGFloat(Float(tmpHeight)!)
                    } else {
                        nil
                    }
                    let model = ImgModel(src: url, width: width, height: height)
                    print("\(NSStringFromClass(Self.self)) \(#function) url: \(model.src) width: \(String(describing: model.width)) height: \(String(describing: model.height))")
                    ret.append(model)
                }
            }
            
            if ret.isEmpty {
                return []
            } else {
                return ret
            }
        }
    }
}
