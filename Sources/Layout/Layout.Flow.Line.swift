public import Direction
import Geometry

extension Layout.Flow {
    public struct Line: Sendable, Hashable {

        public var alignment: Direction::Direction.Vertical.Alignment

        @inlinable
        public init(alignment: Direction::Direction.Vertical.Alignment) {
            self.alignment = alignment
        }
    }
}

#if !hasFeature(Embedded)
    extension Layout.Flow.Line: Codable {}
#endif
