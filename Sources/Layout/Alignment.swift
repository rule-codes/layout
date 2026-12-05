public import Direction

public struct Alignment: Sendable, Hashable {

    public var horizontal: Direction::Direction.Horizontal.Alignment

    public var vertical: Direction::Direction.Vertical.Alignment

    @inlinable
    public init(horizontal: Direction::Direction.Horizontal.Alignment, vertical: Direction::Direction.Vertical.Alignment) {
        self.horizontal = horizontal
        self.vertical = vertical
    }
}

extension Alignment {

    public static let top = Self(horizontal: .center, vertical: .top)

    public static let leading = Self(horizontal: .leading, vertical: .center)

    public static let center = Self(horizontal: .center, vertical: .center)

    public static let trailing = Self(horizontal: .trailing, vertical: .center)

    public static let bottom = Self(horizontal: .center, vertical: .bottom)
}

extension Alignment {

    /// The alignment at the top, placed horizontally by `horizontal`: `.top(.center)` is `.top`.
    @inlinable
    public static func top(_ horizontal: Direction::Direction.Horizontal.Alignment) -> Self {
        Self(horizontal: horizontal, vertical: .top)
    }

    /// The alignment at the bottom, placed horizontally by `horizontal`: `.bottom(.center)` is `.bottom`.
    @inlinable
    public static func bottom(_ horizontal: Direction::Direction.Horizontal.Alignment) -> Self {
        Self(horizontal: horizontal, vertical: .bottom)
    }
}

extension Alignment {

    @available(*, deprecated, message: "rewrite: top(.leading)")
    public static let topLeading = Self(horizontal: .leading, vertical: .top)

    @available(*, deprecated, message: "rewrite: top(.trailing)")
    public static let topTrailing = Self(horizontal: .trailing, vertical: .top)

    @available(*, deprecated, message: "rewrite: bottom(.leading)")
    public static let bottomLeading = Self(horizontal: .leading, vertical: .bottom)

    @available(*, deprecated, message: "rewrite: bottom(.trailing)")
    public static let bottomTrailing = Self(horizontal: .trailing, vertical: .bottom)
}

#if !hasFeature(Embedded)
    extension Alignment: Codable {}
#endif
