import XCTest
@testable import ExamQuestionType

/// 解析层：libxml2 节点封装的行为约束。
final class HTMLDocumentTests: XCTestCase {

    func testFirstElementFindsElementAndAttributes() throws {
        let document = try HTMLDocument(html: "<div><table border=\"1\" class=\"t\"><tr><td>A</td></tr></table></div>")

        let table = try XCTUnwrap(document.firstElement(named: "table"))
        XCTAssertEqual(table.name, "table")
        XCTAssertEqual(table.attributes["border"], "1")
        XCTAssertEqual(table.attributes["class"], "t")
    }

    func testChildrenKeepTextAndElementOrder() throws {
        let document = try HTMLDocument(html: "<p>a<u>b</u>c</p>")
        let paragraph = try XCTUnwrap(document.firstElement(named: "p"))

        XCTAssertEqual(paragraph.children.count, 3)
        XCTAssertEqual(paragraph.children[0].text, "a")
        XCTAssertEqual(paragraph.children[1].name, "u")
        XCTAssertEqual(paragraph.children[1].textContent, "b")
        XCTAssertEqual(paragraph.children[2].text, "c")
    }

    func testTextContentMergesDescendants() throws {
        let document = try HTMLDocument(html: "<p>清华 <b>2020</b> 毕业</p>")
        let paragraph = try XCTUnwrap(document.firstElement(named: "p"))

        // 元素节点不保留标签边界
        XCTAssertEqual(paragraph.textContent, "清华 2020 毕业")
        // 元素节点没有自身文本
        XCTAssertNil(paragraph.text)
    }

    func testAllMatchNodeReturnsDocumentOrder() throws {
        let document = try HTMLDocument(html: "<div><br><span><br></span></div>")
        let root = try XCTUnwrap(document.firstElement(named: "div"))

        let brs = root.allMatchNode(tagName: "br")
        XCTAssertEqual(brs.count, 2)
        XCTAssertEqual(brs.first?.parent?.name, "div")
        XCTAssertEqual(brs.last?.parent?.name, "span", "顺序应是文档序，不是回溯序")
    }

    /// 节点必须自持文档：文档释放后仍能安全访问，避免悬垂指针。
    func testNodeOutlivesDocument() throws {
        weak var weakDocument: HTMLDocument?
        var node: HTMLNode?

        autoreleasepool {
            let document = try? HTMLDocument(html: "<p>stillalive</p>")
            weakDocument = document
            node = document?.firstElement(named: "p")
        }

        XCTAssertNil(weakDocument, "文档应当已释放")
        XCTAssertEqual(node?.textContent, "stillalive", "节点应保证文档存活到自身释放")
    }

    func testInvalidHTMLFallsBackToParseableContent() throws {
        // 标签未闭合时不应抛错，交给 libxml2 容错
        let document = try HTMLDocument(html: "<p>abc<b>def")
        let paragraph = try XCTUnwrap(document.firstElement(named: "p"))

        XCTAssertEqual(paragraph.textContent, "abcdef")
    }
}
