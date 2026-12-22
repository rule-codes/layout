import Geometry

extension Layout.Grid {
    public struct Map {
        @usableFromInline
        let grid: Layout<Scalar, Space>.Grid<Content>

        @usableFromInline
        init(grid: borrowing Layout<Scalar, Space>.Grid<Content>) {
            self.grid = copy grid
        }
    }
}

extension Layout.Grid.Map: Swift.Sendable where Scalar: Swift.Sendable, Space: Swift.Sendable, Content: Swift.Sendable {}
extension Layout.Grid.Map: Swift.Equatable where Scalar: Swift.Equatable, Space: Swift.Equatable, Content: Swift.Equatable {}
extension Layout.Grid.Map: Swift.Hashable where Scalar: Swift.Hashable, Space: Swift.Hashable, Content: Swift.Hashable {}
