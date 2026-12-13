extension __LayoutCross {
    public enum Alignment: Sendable, Hashable, CaseIterable {

        case leading

        case center

        case trailing

        case fill
    }
}

#if !hasFeature(Embedded)
    extension __LayoutCross.Alignment: Codable {}
#endif
