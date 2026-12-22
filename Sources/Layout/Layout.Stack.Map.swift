import Axis
import Direction

extension Layout.Stack {
    public struct Map {
        @usableFromInline
        let stack: Layout<Scalar, Space>.Stack<Content>

        @usableFromInline
        init(stack: borrowing Layout<Scalar, Space>.Stack<Content>) {
            self.stack = copy stack
        }
    }
}

extension Layout.Stack.Map: Swift.Sendable where Scalar: Swift.Sendable, Space: Swift.Sendable, Content: Swift.Sendable {}
extension Layout.Stack.Map: Swift.Equatable where Scalar: Swift.Equatable, Space: Swift.Equatable, Content: Swift.Equatable {}
extension Layout.Stack.Map: Swift.Hashable where Scalar: Swift.Hashable, Space: Swift.Hashable, Content: Swift.Hashable {}
