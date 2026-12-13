import Testing

@testable import Layout

@Suite
struct `Alignment Tests` {
    @Test
    func `Alignment presets`() {
        let topLeading: TestLayout.Alignment = .top(.leading)
        #expect(topLeading.horizontal == .leading)
        #expect(topLeading.vertical == .top)

        let center: TestLayout.Alignment = .center
        #expect(center.horizontal == .center)
        #expect(center.vertical == .center)

        let bottomTrailing: TestLayout.Alignment = .bottom(.trailing)
        #expect(bottomTrailing.horizontal == .trailing)
        #expect(bottomTrailing.vertical == .bottom)
    }

    @Test
    func `Alignment custom`() {
        let custom: TestLayout.Alignment = .init(horizontal: .trailing, vertical: .top)
        #expect(custom.horizontal == .trailing)
        #expect(custom.vertical == .top)
    }

    @Test
    func `Alignment Equatable`() {
        let a: TestLayout.Alignment = .center
        let b: TestLayout.Alignment = .init(horizontal: .center, vertical: .center)
        #expect(a == b)
    }
}
