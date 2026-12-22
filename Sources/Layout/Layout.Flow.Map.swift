import Direction
import Geometry

extension Layout.Flow {
    public struct Map {
        @usableFromInline
        let flow: Layout<Scalar, Space>.Flow<Content>

        @usableFromInline
        init(flow: borrowing Layout<Scalar, Space>.Flow<Content>) {
            self.flow = copy flow
        }
    }
}

extension Layout.Flow.Map: Swift.Sendable where Scalar: Swift.Sendable, Space: Swift.Sendable, Content: Swift.Sendable {}
extension Layout.Flow.Map: Swift.Equatable where Scalar: Swift.Equatable, Space: Swift.Equatable, Content: Swift.Equatable {}
extension Layout.Flow.Map: Swift.Hashable where Scalar: Swift.Hashable, Space: Swift.Hashable, Content: Swift.Hashable {}
