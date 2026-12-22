//
//  QueContentModel.swift
//  ListenSpeak
//
//  Created by ios on 2024/6/11.
//

import UIKit

protocol QueContentModelDelegate: NSObjectProtocol {
        
    func contentDidChange(model: QueContentModel)
}

protocol QueContentModel {

    var contentInset: UIEdgeInsets { set get } 
    
    var estimatedHeight: CGFloat? { get set }
}
