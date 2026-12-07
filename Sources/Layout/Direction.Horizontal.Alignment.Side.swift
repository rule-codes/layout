public import Direction

extension Direction::Direction.Horizontal.Alignment {
    public enum Side: Sendable, Hashable, CaseIterable {

        case leading

        case trailing
    }
}

#if !hasFeature(Embedded)
    extension Direction::Direction.Horizontal.Alignment.Side: Codable {}
#endif
