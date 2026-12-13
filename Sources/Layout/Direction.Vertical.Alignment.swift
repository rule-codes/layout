public import Direction

extension Direction::Direction.Vertical {

    public enum Alignment: Sendable, Hashable {

        case top

        case center

        case bottom

        case baseline(Direction::Direction.Vertical.Baseline)
    }
}

extension Direction::Direction.Vertical.Alignment: CaseIterable {

    public static var allCases: [Direction::Direction.Vertical.Alignment] {
        [.top, .center, .bottom, .baseline(.first), .baseline(.last)]
    }
}

#if !hasFeature(Embedded)
    extension Direction::Direction.Vertical.Alignment: Codable {}
#endif
