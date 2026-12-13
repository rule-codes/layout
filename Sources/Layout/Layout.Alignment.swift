public import Direction

extension Layout where Scalar: ~Copyable {

    public typealias Alignment = __LayoutAlignment
}

public struct __LayoutAlignment: Sendable, Hashable {

    public var horizontal: Direction::Direction.Horizontal.Alignment

    public var vertical: Direction::Direction.Vertical.Alignment

    @inlinable
    public init(horizontal: Direction::Direction.Horizontal.Alignment, vertical: Direction::Direction.Vertical.Alignment) {
        self.horizontal = horizontal
        self.vertical = vertical
    }
}

extension __LayoutAlignment {

    public static let top = Self(horizontal: .center, vertical: .top)

    public static let leading = Self(horizontal: .leading, vertical: .center)

    public static let center = Self(horizontal: .center, vertical: .center)

    public static let trailing = Self(horizontal: .trailing, vertical: .center)

    public static let bottom = Self(horizontal: .center, vertical: .bottom)
}

extension __LayoutAlignment {

    @inlinable
    public static func top(_ horizontal: Direction::Direction.Horizontal.Alignment) -> Self {
        Self(horizontal: horizontal, vertical: .top)
    }

    @inlinable
    public static func bottom(_ horizontal: Direction::Direction.Horizontal.Alignment) -> Self {
        Self(horizontal: horizontal, vertical: .bottom)
    }
}

#if !hasFeature(Embedded)
    extension __LayoutAlignment: Codable {}
#endif
