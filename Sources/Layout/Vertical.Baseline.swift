public import Direction

extension Vertical {

    public enum Baseline: Sendable, Hashable, CaseIterable {

        case first

        case last
    }
}

#if !hasFeature(Embedded)
    extension Vertical.Baseline: Codable {}
#endif
