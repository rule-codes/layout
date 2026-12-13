public import Axis
public import Direction

extension Layout where Scalar: ~Copyable {

    public typealias Corner = __LayoutCorner
}

public struct __LayoutCorner: Sendable, Hashable {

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

extension __LayoutCorner {

    @inlinable
    public static func top(_ horizontal: Direction::Direction.Horizontal.Alignment.Side) -> __LayoutCorner {
        __LayoutCorner(horizontal: horizontal, vertical: .top)
    }

    @inlinable
    public static func bottom(_ horizontal: Direction::Direction.Horizontal.Alignment.Side) -> __LayoutCorner {
        __LayoutCorner(horizontal: horizontal, vertical: .bottom)
    }
}

extension __LayoutCorner: CaseIterable {

    public static let allCases: [__LayoutCorner] = [
        .top(.leading), .top(.trailing), .bottom(.leading), .bottom(.trailing),
    ]
}

extension __LayoutCorner {

    @inlinable
    public static func opposite(_ corner: __LayoutCorner) -> __LayoutCorner {
        __LayoutCorner(horizontal: .opposite(corner.horizontal), vertical: .opposite(corner.vertical))
    }

    @inlinable
    public var opposite: __LayoutCorner {
        Self.opposite(self)
    }

    @inlinable
    public static prefix func ! (value: __LayoutCorner) -> __LayoutCorner {
        value.opposite
    }
}

extension __LayoutCorner {

    @inlinable
    public static func isTop(_ corner: __LayoutCorner) -> Bool {
        corner.vertical == .top
    }

    @inlinable
    public var isTop: Bool { Self.isTop(self) }

    @inlinable
    public static func isBottom(_ corner: __LayoutCorner) -> Bool {
        corner.vertical == .bottom
    }

    @inlinable
    public var isBottom: Bool { Self.isBottom(self) }

    @inlinable
    public static func isLeading(_ corner: __LayoutCorner) -> Bool {
        corner.horizontal == .leading
    }

    @inlinable
    public var isLeading: Bool { Self.isLeading(self) }

    @inlinable
    public static func isTrailing(_ corner: __LayoutCorner) -> Bool {
        corner.horizontal == .trailing
    }

    @inlinable
    public var isTrailing: Bool { Self.isTrailing(self) }
}

extension __LayoutCorner {

    @inlinable
    public static func adjacent(_ corner: __LayoutCorner, along axis: Axis<2>) -> __LayoutCorner {
        axis == .horizontal
            ? __LayoutCorner(horizontal: .opposite(corner.horizontal), vertical: corner.vertical)
            : __LayoutCorner(horizontal: corner.horizontal, vertical: .opposite(corner.vertical))
    }

    @inlinable
    public func adjacent(along axis: Axis<2>) -> __LayoutCorner {
        Self.adjacent(self, along: axis)
    }
}

#if !hasFeature(Embedded)
    extension __LayoutCorner: Codable {}
#endif
