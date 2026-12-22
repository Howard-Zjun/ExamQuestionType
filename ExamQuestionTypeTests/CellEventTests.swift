import XCTest
@testable import ExamQuestionType

/// 单元回调：单元只负责把用户动作喊出来，写模型由控制器在钩子里完成。
final class CellEventTests: XCTestCase {

    private func makeEssayCell() throws -> QueContentEssayCell {
        let question = QuestionNode(videoUrl: nil, voiceUrl: nil, subquestions: nil,
                                    content: "写一则通知", correctAnswers: nil, options: nil,
                                    type: .Essay, no: nil, isNormal: true)
        let model = try XCTUnwrap(QueContentEssayModel(question: question, index: 0, isResult: false))
        let cell = QueContentEssayCell(style: .default, reuseIdentifier: "QueContentEssayCell")
        cell.render(model)
        return cell
    }

    func testEssayCellForwardsTextChange() throws {
        let cell = try makeEssayCell()
        var texts: [String] = []
        cell.textDidChange = { texts.append($0) }

        let probe = UITextView()
        probe.text = "hello"
        cell.textViewDidChange(probe)

        XCTAssertEqual(texts, ["hello"])
    }

    /// 单元不写模型：写答案属于控制器的职责，这里锁住边界。
    func testEssayCellDoesNotMutateModel() throws {
        let cell = try makeEssayCell()
        cell.textDidChange = { _ in }

        let probe = UITextView()
        probe.text = "hello"
        cell.textViewDidChange(probe)

        XCTAssertEqual(cell.model?.getAnswer(), "", "单元不应直接写模型")
    }

    func testEssayCellReportsItsIndexPathOnBeginEditing() throws {
        let cell = try makeEssayCell()
        let target = IndexPath(row: 5, section: 0)
        cell.indexPath = target

        var reported: IndexPath?
        cell.actionDidChange = { reported = $0 }
        cell.textViewDidBeginEditing(UITextView())

        XCTAssertEqual(reported, target)
    }

    func testCellsWithoutCallbacksDoNotCrash() throws {
        let cell = try makeEssayCell()
        let probe = UITextView()
        probe.text = "nobody listens"

        cell.textViewDidChange(probe)
        cell.textViewDidBeginEditing(probe)

        XCTAssertEqual(cell.model?.getAnswer(), "")
    }

    func testOptionCellForwardsSelection() {
        let cell = SelectFillBlankOptionCell(frame: .init(x: 0, y: 0, width: 320, height: 200))
        var selections: [(Int, Int)] = []
        cell.selectOptionBlock = { selections.append(($0, $1)) }
        cell.set(index: 2, options: ["A", "B"], selectIndex: nil)

        // 直接触发数据源回调，绕开真实点击
        cell.tableView(UITableView(), didSelectRowAt: .init(row: 1, section: 0))

        XCTAssertEqual(selections.count, 1)
        XCTAssertEqual(selections.first?.0, 2, "应带回选项所属的空位序号")
        XCTAssertEqual(selections.first?.1, 1)
    }

    func testFillBlankCellTakesModelOnRender() throws {
        let question = QuestionNode(videoUrl: nil, voiceUrl: nil, subquestions: nil,
                                    content: "He (1) ___ to school.", correctAnswers: ["goes"],
                                    options: nil, type: .FillBlank, no: nil, isNormal: true)
        let model = try XCTUnwrap(QueContentFillBlankModel(question: question, isResult: false))
        let cell = QueContentFillBlankCell(style: .default, reuseIdentifier: "QueContentFillBlankCell")

        XCTAssertNil(cell.model)
        cell.render(model)
        XCTAssertNotNil(cell.model)
    }
}
