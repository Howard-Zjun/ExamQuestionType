import UIKit
import SnapKit

class QueContentSelectFillBlankCell: UITableViewCell, QueContentRenderingCell {
    
    var contentSizeDidChange: (() -> Void)?

    var actionDidChange: ((Int) -> Void)?
    
    private var observation: NSKeyValueObservation?

    /// 唯一写入入口：渲染模型
    func render(_ model: QueContentSelectFillBlankModel) {
        self.model = model
    }
    
    private(set) var model: QueContentSelectFillBlankModel? {
        didSet {
            guard let model = model else { return }
            model.delegate = self
            
            textView.attributedText = model.resultAttributed
            textView.snp.updateConstraints { make in
                make.top.equalToSuperview().inset(model.contentInset.top)
                make.bottom.equalToSuperview().inset(model.contentInset.bottom)
                make.leading.equalToSuperview().inset(model.contentInset.left)
                make.trailing.equalToSuperview().inset(model.contentInset.right)
            }
        }
    }
    
    // MARK: - view
    private lazy var textView: DisRangeAbleTextView = {
        let textView = DisRangeAbleTextView()
        textView.backgroundColor = .systemBackground
        textView.textColor = .label
        textView.autocapitalizationType = .sentences
        textView.font = .systemFont(ofSize: 18)
        textView.delegate = self
        textView.isEditable = false
        textView.linkTextAttributes = .init()
        textView.isScrollEnabled = false // 让 textView 自动撑大 Cell
        return textView
    }()

    // MARK: - init
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupView()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupView()
    }

    private func setupView() {
        contentView.clipsToBounds = true
        contentView.contentMode = .center
        contentView.isMultipleTouchEnabled = true
        contentView.addSubview(textView)
        textView.snp.makeConstraints { make in
            make.top.bottom.leading.trailing.equalToSuperview()
        }
        observation = textView.observe(\.contentSize, options: .new) { [weak self] textView, change in
            guard let self = self else { return }
            print("\(NSStringFromClass(Self.self)) \(#function): 变化高度\(textView.contentSize)")

            NSObject.cancelPreviousPerformRequests(withTarget: self, selector: #selector(responseSize), object: nil)
            self.perform(#selector(responseSize), with: nil, afterDelay: 0.1)
        }
    }
    
    deinit {
        observation?.invalidate()
    }
    
    // MARK: - target
    @objc func responseSize() {
        guard let model = model else { return }
        let height = ceil(textView.contentSize.height + model.contentInset.top + model.contentInset.bottom)
        guard model.estimatedHeight != height else { return }
        model.estimatedHeight = height
        contentSizeDidChange?()
    }
}

// MARK: - UITextViewDelegate
extension QueContentSelectFillBlankCell: UITextViewDelegate {
    
    func textView(_ textView: UITextView, primaryActionFor textItem: UITextItem, defaultAction: UIAction) -> UIAction? {
        guard case let .link(url) = textItem.content,
              url.absoluteString.hasPrefix(snFillBlankURLPrefix),
              let str = url.absoluteString.components(separatedBy: snSeparate).last,
              let index = Int(str) else {
            return nil
        }

        return UIAction { [weak self] _ in
            self?.actionDidChange?(index)
        }
    }
}

// MARK: - QueContentModelDelegate
extension QueContentSelectFillBlankCell: QueContentModelDelegate {
    
    func contentDidChange(model: any QueContentModel) {
        guard let model = self.model else { return }
        textView.attributedText = model.resultAttributed
    }
}
