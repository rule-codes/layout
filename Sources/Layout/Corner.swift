public import Axis
public import Direction

public struct Corner: Sendable, Hashable {

    public var horizontal: Direction::Direction.Horizontal.Alignment.Side

    public var vertical: Direction::Direction.Vertical.Alignment.Side

    @inlinable
    public init(horizontal: Direction::Direction.Horizontal.Alignment.Side, vertical: Direction::Direction.Vertical.Alignment.Side) {
        self.horizontal = horizontal
        self.vertical = vertical
    }
}

extension Direction::Direction.Horizontal.Alignment {
}

extension Direction::Direction.Horizontal.Alignment.Side {

    @inlinable
    public static func opposite(_ side: Self) -> Self {
        switch side {
        case .leading: return .trailing
        case .trailing: return .leading
        }
    }

    @inlinable
    public var opposite: Self {
        Self.opposite(self)
    }
}

extension Direction::Direction.Horizontal {

    @inlinable
    public init(_ side: Direction::Direction.Horizontal.Alignment.Side, direction: Layout.Direction) {
        switch (side, direction) {
        case (.leading, .leftToRight), (.trailing, .rightToLeft):
            self = .leftward

        case (.trailing, .leftToRight), (.leading, .rightToLeft):
            self = .rightward
        }
    }
}

extension Direction::Direction.Vertical.Alignment {
}

extension Direction::Direction.Vertical.Alignment.Side {

    @inlinable
    public static func opposite(_ side: Self) -> Self {
        switch side {
        case .top: return .bottom
        case .bottom: return .top
        }
    }

    @inlinable
    public var opposite: Self {
        Self.opposite(self)
    }
}

extension Direction::Direction.Vertical {

    @inlinable
    public init(_ side: Direction::Direction.Vertical.Alignment.Side) {
        switch side {
        case .top: self = .upward
        case .bottom: self = .downward
        }
    }
}

extension Corner {

    /// The top corner on the `horizontal` side.
    @inlinable
    public static func top(_ horizontal: Direction::Direction.Horizontal.Alignment.Side) -> Corner {
        Corner(horizontal: horizontal, vertical: .top)
    }

    /// The bottom corner on the `horizontal` side.
    @inlinable
    public static func bottom(_ horizontal: Direction::Direction.Horizontal.Alignment.Side) -> Corner {
        Corner(horizontal: horizontal, vertical: .bottom)
    }
}

extension Corner {

    @available(*, deprecated, message: "rewrite: top(.leading)")
    public static let topLeading = Corner(horizontal: .leading, vertical: .top)

    @available(*, deprecated, message: "rewrite: top(.trailing)")
    public static let topTrailing = Corner(horizontal: .trailing, vertical: .top)

    @available(*, deprecated, message: "rewrite: bottom(.leading)")
    public static let bottomLeading = Corner(horizontal: .leading, vertical: .bottom)

    @available(*, deprecated, message: "rewrite: bottom(.trailing)")
    public static let bottomTrailing = Corner(horizontal: .trailing, vertical: .bottom)
}

extension Corner: CaseIterable {

    public static let allCases: [Corner] = [
        .top(.leading), .top(.trailing), .bottom(.leading), .bottom(.trailing),
    ]
}

extension Corner {

    @inlinable
    public static func opposite(_ corner: Corner) -> Corner {
        Corner(horizontal: .opposite(corner.horizontal), vertical: .opposite(corner.vertical))
    }

    @inlinable
    public var opposite: Corner {
        Self.opposite(self)
    }

    @inlinable
    public static prefix func ! (value: Corner) -> Corner {
        value.opposite
    }
}

extension Corner {

    @inlinable
    public static func isTop(_ corner: Corner) -> Bool {
        corner.vertical == .top
    }

    @inlinable
    public var isTop: Bool { Self.isTop(self) }

    @inlinable
    public static func isBottom(_ corner: Corner) -> Bool {
        corner.vertical == .bottom
    }

    @inlinable
    public var isBottom: Bool { Self.isBottom(self) }

    @inlinable
    public static func isLeading(_ corner: Corner) -> Bool {
        corner.horizontal == .leading
    }

    @inlinable
    public var isLeading: Bool { Self.isLeading(self) }

    @inlinable
    public static func isTrailing(_ corner: Corner) -> Bool {
        corner.horizontal == .trailing
    }

    @inlinable
    public var isTrailing: Bool { Self.isTrailing(self) }
}

extension Corner {

    /// The corner next to `corner` along `axis`: along `.horizontal` the other horizontal side, along
    /// `.vertical` the other vertical side.
    @inlinable
    public static func adjacent(_ corner: Corner, along axis: Axis<2>) -> Corner {
        axis == .horizontal
            ? Corner(horizontal: .opposite(corner.horizontal), vertical: corner.vertical)
            : Corner(horizontal: corner.horizontal, vertical: .opposite(corner.vertical))
    }

    /// The corner next to this one along `axis`.
    @inlinable
    public func adjacent(along axis: Axis<2>) -> Corner {
        Self.adjacent(self, along: axis)
    }
}

extension Corner {

    @available(*, deprecated, message: "rewrite: adjacent($0, along: .horizontal)")
    @inlinable
    public static func horizontalAdjacent(_ corner: Corner) -> Corner {
        adjacent(corner, along: .horizontal)
    }

    @available(*, deprecated, message: "rewrite: adjacent(along: .horizontal)")
    @inlinable
    public var horizontalAdjacent: Corner {
        adjacent(along: .horizontal)
    }

    @available(*, deprecated, message: "rewrite: adjacent($0, along: .vertical)")
    @inlinable
    public static func verticalAdjacent(_ corner: Corner) -> Corner {
        adjacent(corner, along: .vertical)
    }

    @available(*, deprecated, message: "rewrite: adjacent(along: .vertical)")
    @inlinable
    public var verticalAdjacent: Corner {
        adjacent(along: .vertical)
    }
}

#if !hasFeature(Embedded)
    extension Corner: Codable {}
#endif
