//
//  QueContentSelectOptionCell.swift
//  ExamQuestionType
//
//  Created by Howard-Zjun on 2024/07/09.
//

import UIKit
import SnapKit

class QueContentSelectOptionCell: UITableViewCell, QueContentRenderingCell {

    /// 唯一写入入口：渲染模型
    func render(_ model: QueContentSelectOptionModel) {
        self.model = model
    }
    
    private(set) var model: QueContentSelectOptionModel? {
        didSet {
            guard let model = model else { return }
            stackView.snp.updateConstraints { make in
                make.top.equalToSuperview().inset(model.contentInset.top)
                make.bottom.equalToSuperview().inset(model.contentInset.bottom)
                make.left.equalToSuperview().inset(model.contentInset.left)
                make.right.equalToSuperview().inset(model.contentInset.right)
            }
            reloadOptions()
        }
    }
    
    // MARK: - view
    private lazy var stackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .vertical
        return stackView
    }()
    
    // MARK: - life
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        contentView.addSubview(stackView)
        stackView.snp.makeConstraints { make in
            make.left.equalToSuperview().inset(20)
            make.right.equalToSuperview().inset(20)
            make.top.equalToSuperview().inset(0)
            make.bottom.equalToSuperview().inset(0)
        }
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}

private extension QueContentSelectOptionCell {

    func reloadOptions() {
        guard let model = model else { return }
        for view in stackView.arrangedSubviews {
            stackView.removeArrangedSubview(view)
            view.removeFromSuperview()
        }

        for (index, option) in model.options.enumerated() {
            let row = UIControl()
            row.tag = index
            row.addTarget(self, action: #selector(selectOption(_:)), for: .touchUpInside)
            row.snp.makeConstraints { make in
                make.height.greaterThanOrEqualTo(44)
            }

            if option.contains("<img") {
                let imageView = UIImageView()
                imageView.contentMode = .scaleAspectFit
                row.addSubview(imageView)
                imageView.snp.makeConstraints { make in
                    make.leading.equalToSuperview().inset(16)
                    make.top.bottom.equalToSuperview().inset(4)
                    make.width.height.equalTo(36)
                }
                if let image = QueContentImgModel.ImgModel.load(html: option)?.first {
                    imageView.sd_setImage(with: image.src, placeholderImage: UIImage(systemName: "doc"))
                } else {
                    imageView.image = UIImage(systemName: "doc")
                }
            } else {
                let label = UILabel()
                label.font = .systemFont(ofSize: 17)
                label.numberOfLines = 0
                label.text = option
                row.addSubview(label)
                label.snp.makeConstraints { make in
                    make.edges.equalToSuperview().inset(UIEdgeInsets(top: 10, left: 16, bottom: 10, right: 16))
                }
            }
            stackView.addArrangedSubview(row)
        }
        updateSelection()
    }

    @objc func selectOption(_ sender: UIControl) {
        model?.selectIndex = sender.tag
        updateSelection()
    }

    func updateSelection() {
        let selectIndex = model?.selectIndex
        for row in stackView.arrangedSubviews {
            row.backgroundColor = selectIndex == row.tag ? .blue : .white
        }
    }
}


