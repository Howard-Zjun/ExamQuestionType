import XCTest
@testable import ExamQuestionType

/// 表格布局：跨行跨列占位、行高与末列补宽。
final class TableLayoutTests: XCTestCase {

    // MARK: - 夹具

    private func makeQuestion() -> QuestionNode {
        QuestionNode(videoUrl: nil,
                     voiceUrl: nil,
                     subquestions: nil,
                     content: nil,
                     correctAnswers: nil,
                     options: nil,
                     type: .FillBlank,
                     no: nil,
                     isNormal: true)
    }

    private func makeTableModel(_ html: String) throws -> TableModel {
        let document = try HTMLDocument(html: html)
        let node = try XCTUnwrap(document.firstElement(named: "table"))
        return try XCTUnwrap(TableModel(node: node, question: makeQuestion(), isResult: false))
    }

    // MARK: - 跨行占位

    func testRowspanPushesNextRowCellToSecondColumn() throws {
        // 第一行 A 跨两行：第二行只有一个 C，必须让到第 2 列
        let model = try makeTableModel("""
        <table>
          <tr><td rowspan="2">A</td><td>B</td></tr>
          <tr><td>C</td></tr>
        </table>
        """)

        XCTAssertEqual(model.rowCount, 2)
        XCTAssertEqual(model.maxColCount, 2)
        XCTAssertEqual(model.expansionTrModels.count, 3)

        let cells = model.expansionTrModels
        XCTAssertEqual(cells[0].columnIndex, 0)
        XCTAssertEqual(cells[0].rowIndex, 0)
        XCTAssertEqual(cells[0].rowSpan, 2)
        XCTAssertEqual(cells[1].columnIndex, 1)
        XCTAssertEqual(cells[2].columnIndex, 1, "跨行占位后，第二行首单元应落在第 2 列")
        XCTAssertEqual(cells[2].rowIndex, 1)
    }

    func testColspanAdvancesFollowingCell() throws {
        let model = try makeTableModel("""
        <table>
          <tr><td colspan="2">A</td></tr>
          <tr><td>B</td><td>C</td></tr>
        </table>
        """)

        XCTAssertEqual(model.maxColCount, 2)
        let cells = model.expansionTrModels
        XCTAssertEqual(cells[0].columnSpan, 2)
        XCTAssertEqual(cells[1].columnIndex, 0)
        XCTAssertEqual(cells[2].columnIndex, 1)
    }

    func testRowspanAndColspanMixed() throws {
        let model = try makeTableModel("""
        <table>
          <tr><td rowspan="2" colspan="2">A</td><td>B</td></tr>
          <tr><td>C</td></tr>
          <tr><td>D</td><td>E</td><td>F</td></tr>
        </table>
        """)

        XCTAssertEqual(model.rowCount, 3)
        XCTAssertEqual(model.maxColCount, 3)
        let cells = model.expansionTrModels
        // 第 3 行三个单元应依次落在 0、1、2 列
        XCTAssertEqual(cells[3].columnIndex, 0)
        XCTAssertEqual(cells[4].columnIndex, 1)
        XCTAssertEqual(cells[5].columnIndex, 2)
    }

    // MARK: - 尺寸

    private let contentWidth: CGFloat = 320

    func testAdjustSizeGivesEveryCellPositiveSize() throws {
        let model = try makeTableModel("""
        <table>
          <tr><td>A</td><td>B</td></tr>
          <tr><td>C</td><td>D</td></tr>
        </table>
        """)
        model.adjustSize(contentWidth: contentWidth)

        for cell in model.expansionTrModels {
            XCTAssertGreaterThan(cell.width, 0, "单元宽度必须为正")
            XCTAssertGreaterThan(cell.height, 0, "单元高度必须为正")
        }
    }

    func testCellsInSameRowDoNotOverlap() throws {
        let model = try makeTableModel("""
        <table>
          <tr><td>left</td><td>right</td></tr>
        </table>
        """)
        model.adjustSize(contentWidth: contentWidth)

        let cells = model.expansionTrModels.sorted { $0.x < $1.x }
        XCTAssertEqual(cells.count, 2)
        XCTAssertGreaterThanOrEqual(cells[1].x, cells[0].x + cells[0].width - 0.5, "同一行单元不应重叠")
    }

    func testCellsInSameRowShareRowHeight() throws {
        let model = try makeTableModel("""
        <table>
          <tr><td>短</td><td>一段明显更长的文字，用来把这一行撑高，验证行高取行内最高单元</td></tr>
        </table>
        """)
        model.adjustSize(contentWidth: contentWidth)

        let cells = model.expansionTrModels
        XCTAssertEqual(cells.count, 2)
        XCTAssertEqual(cells[0].height, cells[1].height, accuracy: 0.5, "行高应取行内最高单元")
    }

    func testTableWithoutRowsIsRejected() throws {
        let document = try HTMLDocument(html: "<table></table>")
        let node = try XCTUnwrap(document.firstElement(named: "table"))

        XCTAssertNil(TableModel(node: node, question: makeQuestion(), isResult: false), "空表格应初始化失败，而不是产出空模型")
    }
}
