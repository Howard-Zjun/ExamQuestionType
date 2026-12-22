//
//  QueContentCellRegistry.swift
//  ExamQuestionType
//
//  模型与单元的绑定关系表：模型只描述内容，由谁渲染留在视图层决定。
//

import UIKit

// MARK: - 渲染协议

/// 单元对外只暴露一个入口：把模型渲染进来。
protocol QueContentRenderingCell: AnyObject {

    associatedtype Model: QueContentModel

    func render(_ model: Model)
}

// MARK: - 绑定表

final class QueContentCellRegistry {

    struct Binding {

        let cellClass: AnyClass

        let reuseID: String

        /// 出队后要做的事：统一设置样式、渲染模型、执行该单元特有的装配。
        let render: (UITableViewCell, QueContentModel, IndexPath) -> Void
    }

    private var bindings: [ObjectIdentifier: Binding] = [:]

    /// 注册「模型类型 → 单元类型」。
    /// - Parameter hook: 该单元特有的装配逻辑（回调闭包等），不需要就别传。
    func register<M: QueContentModel, C: UITableViewCell & QueContentRenderingCell>(
        _ modelType: M.Type,
        _ cellType: C.Type,
        hook: ((C, M, IndexPath) -> Void)? = nil
    ) where C.Model == M {
        bindings[ObjectIdentifier(modelType)] = Binding(
            cellClass: cellType,
            reuseID: String(describing: cellType),
            render: { cell, anyModel, indexPath in
                guard let cell = cell as? C, let model = anyModel as? M else { return }
                cell.selectionStyle = .none
                cell.render(model)
                hook?(cell, model, indexPath)
            }
        )
    }

    func binding(for model: QueContentModel) -> Binding? {
        bindings[ObjectIdentifier(type(of: model))]
    }

    /// 一次性把绑定表里的单元注册给 tableView，重复调用不会重复注册。
    func registerAll(into tableView: UITableView) {
        for binding in bindings.values {
            if Bundle.main.path(forResource: binding.reuseID, ofType: "nib") != nil {
                tableView.register(.init(nibName: binding.reuseID, bundle: nil), forCellReuseIdentifier: binding.reuseID)
            } else {
                tableView.register(binding.cellClass, forCellReuseIdentifier: binding.reuseID)
            }
        }
    }
}

// MARK: - 单元实现

extension QueContentTitleCell: QueContentRenderingCell {
    func render(_ model: QueContentTitleModel) { self.model = model }
}

extension QueContentDescribeCell: QueContentRenderingCell {
    func render(_ model: QueContentDescribeModel) { self.model = model }
}

extension QueContentEssayCell: QueContentRenderingCell {
    func render(_ model: QueContentEssayModel) { self.model = model }
}

extension QueContentFillBlankCell: QueContentRenderingCell {
    func render(_ model: QueContentFillBlankModel) { self.model = model }
}

extension QueContentSelectFillBlankCell: QueContentRenderingCell {
    func render(_ model: QueContentSelectFillBlankModel) { self.model = model }
}

extension QueContentSelectOptionCell: QueContentRenderingCell {
    func render(_ model: QueContentSelectOptionModel) { self.model = model }
}

extension QueContentImgCell: QueContentRenderingCell {
    func render(_ model: QueContentImgModel) { self.model = model }
}

extension QueContentTableCell: QueContentRenderingCell {
    func render(_ model: QueContentTableModel) { self.model = model }
}

extension QueContentVideoCell: QueContentRenderingCell {
    func render(_ model: QueContentVideoModel) { self.model = model }
}

extension QueContentVoiceCell: QueContentRenderingCell {
    func render(_ model: QueContentVoiceModel) { self.model = model }
}
