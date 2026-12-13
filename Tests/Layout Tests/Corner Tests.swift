import Testing

@testable import Direction
@testable import Layout

@Suite
struct `Corner Tests` {
    @Test(arguments: TestLayout.Corner.allCases)
    func presets(corner: TestLayout.Corner) {

        if corner == .top(.leading) {
            #expect(corner.horizontal == .leading)
            #expect(corner.vertical == .top)
        } else if corner == .top(.trailing) {
            #expect(corner.horizontal == .trailing)
            #expect(corner.vertical == .top)
        } else if corner == .bottom(.leading) {
            #expect(corner.horizontal == .leading)
            #expect(corner.vertical == .bottom)
        } else if corner == .bottom(.trailing) {
            #expect(corner.horizontal == .trailing)
            #expect(corner.vertical == .bottom)
        }
    }

    @Test(arguments: TestLayout.Corner.allCases)
    func opposite(corner: TestLayout.Corner) {
        let result = TestLayout.Corner.opposite(corner)
        #expect(result == corner.opposite)
        #expect(result == !corner)
        #expect(result.opposite == corner)
    }

    @Test(arguments: TestLayout.Corner.allCases)
    func `is Top`(corner: TestLayout.Corner) {
        let result = TestLayout.Corner.isTop(corner)
        #expect(result == corner.isTop)
        #expect(result == (corner.vertical == .top))
    }

    @Test(arguments: TestLayout.Corner.allCases)
    func `is Bottom`(corner: TestLayout.Corner) {
        let result = TestLayout.Corner.isBottom(corner)
        #expect(result == corner.isBottom)
        #expect(result == (corner.vertical == .bottom))
    }

    @Test(arguments: TestLayout.Corner.allCases)
    func `is Leading`(corner: TestLayout.Corner) {
        let result = TestLayout.Corner.isLeading(corner)
        #expect(result == corner.isLeading)
        #expect(result == (corner.horizontal == .leading))
    }

    @Test(arguments: TestLayout.Corner.allCases)
    func `is Trailing`(corner: TestLayout.Corner) {
        let result = TestLayout.Corner.isTrailing(corner)
        #expect(result == corner.isTrailing)
        #expect(result == (corner.horizontal == .trailing))
    }

    @Test(arguments: TestLayout.Corner.allCases)
    func `horizontal Adjacent`(corner: TestLayout.Corner) {
        let result = TestLayout.Corner.adjacent(corner, along: .horizontal)
        #expect(result == corner.adjacent(along: .horizontal))
        #expect(result.vertical == corner.vertical)
        #expect(result.horizontal != corner.horizontal)
    }

    @Test(arguments: TestLayout.Corner.allCases)
    func `vertical Adjacent`(corner: TestLayout.Corner) {
        let result = TestLayout.Corner.adjacent(corner, along: .vertical)
        #expect(result == corner.adjacent(along: .vertical))
        #expect(result.horizontal == corner.horizontal)
        #expect(result.vertical != corner.vertical)
    }
}

extension `Corner Tests` {
    @Suite
    struct `Horizontal.Alignment.Side` {
        @Test(arguments: Direction::Direction.Horizontal.Alignment.Side.allCases)
        func opposite(side: Direction::Direction.Horizontal.Alignment.Side) {
            let result = Direction::Direction.Horizontal.Alignment.Side.opposite(side)
            #expect(result == side.opposite)
            #expect(result.opposite == side)
        }
    }
}

extension `Corner Tests` {
    @Suite
    struct `Vertical.Alignment.Side` {
        @Test(arguments: Direction::Direction.Vertical.Alignment.Side.allCases)
        func opposite(side: Direction::Direction.Vertical.Alignment.Side) {
            let result = Direction::Direction.Vertical.Alignment.Side.opposite(side)
            #expect(result == side.opposite)
            #expect(result.opposite == side)
        }
    }
}
