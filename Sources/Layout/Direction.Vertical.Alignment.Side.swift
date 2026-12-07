public import Direction

extension Direction::Direction.Vertical.Alignment {
    public enum Side: Sendable, Hashable, CaseIterable {

        case top

        case bottom
    }
}

#if !hasFeature(Embedded)
    extension Direction::Direction.Vertical.Alignment.Side: Codable {}
#endif
