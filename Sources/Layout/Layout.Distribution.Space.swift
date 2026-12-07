extension __LayoutDistribution {

    public enum Space: Sendable, Hashable, CaseIterable {

        case between

        case around

        case evenly
    }
}

#if !hasFeature(Embedded)
    extension __LayoutDistribution.Space: Swift::Codable {}
#endif
