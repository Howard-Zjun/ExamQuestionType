import XCTest
@testable import ExamQuestionType

/// 绑定表：模型类型 → 单元类型的映射、出队与装配钩子。
final class CellRegistryTests: XCTestCase {

    private func makeEssayModel() throws -> QueContentEssayModel {
        let question = QuestionNode(videoUrl: nil,
                                    voiceUrl: nil,
                                    subquestions: nil,
                                    content: "写一则通知",
                                    correctAnswers: nil,
                                    options: nil,
                                    type: .Essay,
                                    no: nil,
                                    isNormal: true)
        return try XCTUnwrap(QueContentEssayModel(question: question, index: 0, isResult: false))
    }

    private func makeTableView() -> UITableView {
        UITableView(frame: .init(x: 0, y: 0, width: 320, height: 480), style: .plain)
    }

    func testBindingIsKeyedByConcreteModelType() throws {
        let registry = QueContentCellRegistry()
        registry.register(QueContentEssayModel.self, QueContentEssayCell.self)

        XCTAssertNotNil(registry.binding(for: try makeEssayModel()))

        let title = QueContentTitleModel(title: "完形填空", qsTitle: nil)
        XCTAssertNil(registry.binding(for: title), "未注册的模型类型不应命中任何单元")
    }

    func testSubclassAndSuperclassAreDifferentKeys() throws {
        let registry = QueContentCellRegistry()
        registry.register(QueContentFillBlankModel.self, QueContentFillBlankCell.self)
        registry.register(QueContentSelectFillBlankModel.self, QueContentSelectFillBlankCell.self)

        let question = QuestionNode(videoUrl: nil, voiceUrl: nil, subquestions: nil,
                                    content: "He (1) ___ to school.", correctAnswers: ["goes"],
                                    options: nil, type: .FillBlank, no: nil, isNormal: true)
        let fillBlank = try XCTUnwrap(QueContentFillBlankModel(question: question, isResult: false))

        XCTAssertEqual(registry.binding(for: fillBlank)?.reuseID, "QueContentFillBlankCell")
        XCTAssertTrue(registry.binding(for: fillBlank)?.cellClass === QueContentFillBlankCell.self)
    }

    func testRegisterAllMakesCellsDequeuable() throws {
        let registry = QueContentCellRegistry()
        registry.register(QueContentEssayModel.self, QueContentEssayCell.self)

        let tableView = makeTableView()
        registry.registerAll(into: tableView)

        let model = try makeEssayModel()
        let binding = try XCTUnwrap(registry.binding(for: model))
        let cell = tableView.dequeueReusableCell(withIdentifier: binding.reuseID, for: .init(row: 0, section: 0))

        XCTAssertTrue(cell is QueContentEssayCell, "出队结果应与绑定的单元类型一致")
    }

    func testRenderAppliesModelAndStyle() throws {
        let registry = QueContentCellRegistry()
        registry.register(QueContentEssayModel.self, QueContentEssayCell.self)

        let tableView = makeTableView()
        registry.registerAll(into: tableView)

        let model = try makeEssayModel()
        let binding = try XCTUnwrap(registry.binding(for: model))
        let cell = tableView.dequeueReusableCell(withIdentifier: binding.reuseID, for: .init(row: 0, section: 0))

        XCTAssertNil((cell as? QueContentEssayCell)?.model, "出队后模型应为空，直到 render 注入")

        binding.render(cell, model, .init(row: 0, section: 0))

        XCTAssertNotNil((cell as? QueContentEssayCell)?.model)
        XCTAssertEqual(cell.selectionStyle, .none, "样式应统一收在绑定表里")
    }

    /// 钩子是「模型不关心谁来渲染、单元不关心自己在第几行」的接线点，必须拿到真实 index path。
    func testHookReceivesCellModelAndIndexPath() throws {
        let registry = QueContentCellRegistry()
        var hookedRow: Int?
        var hookedCell: QueContentEssayCell?

        registry.register(QueContentEssayModel.self, QueContentEssayCell.self) { cell, _, indexPath in
            hookedCell = cell
            hookedRow = indexPath.row
        }

        let tableView = makeTableView()
        registry.registerAll(into: tableView)

        let model = try makeEssayModel()
        let binding = try XCTUnwrap(registry.binding(for: model))
        let cell = tableView.dequeueReusableCell(withIdentifier: binding.reuseID, for: .init(row: 0, section: 0))
        binding.render(cell, model, .init(row: 3, section: 1))

        XCTAssertEqual(hookedRow, 3)
        XCTAssertTrue(hookedCell === cell)
    }
}
