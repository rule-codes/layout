import Geometry

extension Layout.Grid.Lazy {
    public struct Map {
        @usableFromInline
        let grid: Layout<Scalar, Space>.Grid<Content>.Lazy

        @usableFromInline
        init(grid: borrowing Layout<Scalar, Space>.Grid<Content>.Lazy) {
            self.grid = copy grid
        }
    }
}

extension Layout.Grid.Lazy.Map: Swift.Sendable where Scalar: Swift.Sendable, Space: Swift.Sendable, Content: Swift.Sendable {}
extension Layout.Grid.Lazy.Map: Swift.Equatable where Scalar: Swift.Equatable, Space: Swift.Equatable, Content: Swift.Equatable {}
extension Layout.Grid.Lazy.Map: Swift.Hashable where Scalar: Swift.Hashable, Space: Swift.Hashable, Content: Swift.Hashable {}
