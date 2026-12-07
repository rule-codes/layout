public import Direction

extension Direction::Direction.Vertical {

    public enum Baseline: Sendable, Hashable, CaseIterable {

        case first

        case last
    }
}

#if !hasFeature(Embedded)
    extension Direction::Direction.Vertical.Baseline: Codable {}
#endif
