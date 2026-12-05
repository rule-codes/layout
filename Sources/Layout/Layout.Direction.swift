extension Layout where Scalar: ~Copyable {

    public typealias Direction = __LayoutDirection
}

public enum __LayoutDirection: Sendable, Hashable, CaseIterable {

    case leftToRight

    case rightToLeft
}

extension __LayoutDirection {

    public static var ltr: Self { .leftToRight }

    public static var rtl: Self { .rightToLeft }
}

extension __LayoutDirection {

    @inlinable
    public static func opposite(_ direction: Self) -> Self {
        switch direction {
        case .leftToRight: return .rightToLeft
        case .rightToLeft: return .leftToRight
        }
    }

    @inlinable
    public var opposite: Self {
        Self.opposite(self)
    }
}

#if !hasFeature(Embedded)
    extension __LayoutDirection: Codable {}
#endif
