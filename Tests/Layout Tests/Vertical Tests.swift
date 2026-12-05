import Testing

@testable import Direction
@testable import Layout

@Suite
struct `Vertical.Alignment Tests` {
    @Test(arguments: Direction::Direction.Vertical.Alignment.allCases)
    func cases(alignment: Direction::Direction.Vertical.Alignment) {

        #expect(Direction::Direction.Vertical.Alignment.allCases.contains(alignment))
    }

    @Test
    func `Vertical.Alignment CaseIterable`() {
        #expect(Direction::Direction.Vertical.Alignment.allCases.count == 5)
        #expect(Direction::Direction.Vertical.Alignment.allCases.contains(.top))
        #expect(Direction::Direction.Vertical.Alignment.allCases.contains(.center))
        #expect(Direction::Direction.Vertical.Alignment.allCases.contains(.bottom))
        #expect(Direction::Direction.Vertical.Alignment.allCases.contains(.firstBaseline))
        #expect(Direction::Direction.Vertical.Alignment.allCases.contains(.lastBaseline))
    }

    @Test
    func `Vertical.Alignment baseline convenience`() {
        #expect(Direction::Direction.Vertical.Alignment.firstBaseline == .baseline(.first))
        #expect(Direction::Direction.Vertical.Alignment.lastBaseline == .baseline(.last))
    }
}

@Suite
struct `Vertical.Baseline Tests` {
    @Test(arguments: Direction::Direction.Vertical.Baseline.allCases)
    func cases(baseline: Direction::Direction.Vertical.Baseline) {

        #expect(Direction::Direction.Vertical.Baseline.allCases.contains(baseline))
    }

    @Test
    func `Vertical.Baseline CaseIterable`() {
        #expect(Direction::Direction.Vertical.Baseline.allCases.count == 2)
        #expect(Direction::Direction.Vertical.Baseline.allCases.contains(.first))
        #expect(Direction::Direction.Vertical.Baseline.allCases.contains(.last))
    }
}
