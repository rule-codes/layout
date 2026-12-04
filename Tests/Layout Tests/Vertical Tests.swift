import Testing

@testable import Direction
@testable import Layout

@Suite
struct `Vertical.Alignment Tests` {
    @Test(arguments: Vertical.Alignment.allCases)
    func cases(alignment: Vertical.Alignment) {

        #expect(Vertical.Alignment.allCases.contains(alignment))
    }

    @Test
    func `Vertical.Alignment CaseIterable`() {
        #expect(Vertical.Alignment.allCases.count == 5)
        #expect(Vertical.Alignment.allCases.contains(.top))
        #expect(Vertical.Alignment.allCases.contains(.center))
        #expect(Vertical.Alignment.allCases.contains(.bottom))
        #expect(Vertical.Alignment.allCases.contains(.baseline(.first)))
        #expect(Vertical.Alignment.allCases.contains(.baseline(.last)))
    }
}

@Suite
struct `Vertical.Baseline Tests` {
    @Test(arguments: Vertical.Baseline.allCases)
    func cases(baseline: Vertical.Baseline) {

        #expect(Vertical.Baseline.allCases.contains(baseline))
    }

    @Test
    func `Vertical.Baseline CaseIterable`() {
        #expect(Vertical.Baseline.allCases.count == 2)
        #expect(Vertical.Baseline.allCases.contains(.first))
        #expect(Vertical.Baseline.allCases.contains(.last))
    }
}
