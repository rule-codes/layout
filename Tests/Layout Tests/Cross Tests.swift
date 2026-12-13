import Testing

@testable import Layout

@Suite
struct `Cross.Alignment Tests` {
    @Test(arguments: TestLayout.Cross.Alignment.allCases)
    func cases(alignment: TestLayout.Cross.Alignment) {

        #expect(TestLayout.Cross.Alignment.allCases.contains(alignment))
    }

    @Test
    func `Cross.Alignment CaseIterable`() {
        #expect(TestLayout.Cross.Alignment.allCases.count == 4)
        #expect(TestLayout.Cross.Alignment.allCases.contains(.leading))
        #expect(TestLayout.Cross.Alignment.allCases.contains(.center))
        #expect(TestLayout.Cross.Alignment.allCases.contains(.trailing))
        #expect(TestLayout.Cross.Alignment.allCases.contains(.fill))
    }
}
