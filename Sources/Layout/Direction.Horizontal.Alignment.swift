public import Direction

extension Direction::Direction.Horizontal {

    public enum Alignment: Sendable, Hashable, CaseIterable {

        case leading

        case center

        case trailing
    }
}

extension Direction::Direction.Horizontal.Alignment {

    @inlinable
    public func indent<Scalar: FloatingPoint>(of width: Scalar, in measure: Scalar, direction: Layout.Direction) -> Scalar {
        switch (self, direction) {
        case (.leading, .leftToRight), (.trailing, .rightToLeft): 0
        case (.center, _): (measure - width) / 2
        case (.trailing, .leftToRight), (.leading, .rightToLeft): measure - width
        }
    }
}

#if !hasFeature(Embedded)
    extension Direction::Direction.Horizontal.Alignment: Codable {}
#endif
