//
//  QueContentVideoModel.swift
//  ListenSpeak
//
//  Created by ios on 2024/6/18.
//

import UIKit

class QueContentVideoModel: NSObject, QueContentModel {

    var contentInset: UIEdgeInsets = .zero
    
    var estimatedHeight: CGFloat?

    let videoUrl: String
    
    init?(question: QuestionNode) {
        guard let videoUrl = question.videoUrl else {
            return nil
        }
        self.videoUrl = videoUrl
    }
}
