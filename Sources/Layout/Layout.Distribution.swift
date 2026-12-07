extension Layout where Scalar: ~Copyable {

    public typealias Distribution = __LayoutDistribution
}

public enum __LayoutDistribution: Sendable, Hashable {

    case fill

    case space(Space)
}

#if !hasFeature(Embedded)
    extension __LayoutDistribution: Swift::Codable {}
#endif

extension __LayoutDistribution: Swift::CaseIterable {

    public static var allCases: [__LayoutDistribution] {
        [.fill, .space(.between), .space(.around), .space(.evenly)]
    }
}
