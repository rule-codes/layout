#if (os(macOS) || os(Linux)) && !DEBUG
    import Axis
    import Benchmark
    import Boundary
    import Cardinal
    import Direction
    import Geometry
    import Layout
    import Testing

    extension Allocations {
        enum Plane {}
        typealias Plain = Layout<Double, Plane>

        static let spacing: Plain.Spacing = 8.0
        static let width: Plain.Width = 4.0
        static let height: Plain.Height = 6.0
        static let stack: Plain.Stack<Int> = .vertical(spacing: spacing, content: 1)
        static let flow: Plain.Flow<Int> = .uniform(spacing: spacing, content: 1)
        static let grid: Plain.Grid<Int> = .uniform(spacing: spacing, content: 1)
        static let lazy: Plain.Grid<Int>.Lazy = .uniform(columns: Cardinal(3), spacing: spacing, content: 1)
        static let corner = Plain.Corner.top(.leading)

        @Test
        func `corners and directions`() {
            Self.record("Layout.Corner.adjacent(_:along:)", expected: 0) {
                Benchmark.consume(Plain.Corner.adjacent(Self.corner, along: .horizontal))
            }
            Self.record("Layout.Corner.adjacent(along:)", expected: 0) {
                Benchmark.consume(Self.corner.adjacent(along: .vertical))
            }
            Self.record("Boundary.Corner.init(_:direction:)", expected: 0) {
                Benchmark.consume(Boundary.Corner(Self.corner, direction: .rightToLeft))
            }
            Self.record("Direction::Direction.Horizontal.Alignment.indent(of:in:direction:)", expected: 0) {
                Benchmark.consume(
                    Direction.Horizontal.Alignment.trailing.indent(of: 2.0, in: 10.0, direction: .leftToRight)
                )
            }
            Self.record("Direction::Direction.Horizontal.init(_:direction:)", expected: 0) {
                Benchmark.consume(Direction.Horizontal(.leading, direction: .rightToLeft))
            }
        }

        @Test
        func `stacks`() {
            Self.record("Layout.Stack.init(axis:spacing:alignment:content:)", expected: 0) {
                Benchmark.consume(Plain.Stack<Int>(axis: .horizontal, spacing: Self.spacing, alignment: .fill, content: 1))
            }
            Self.record("Layout.Stack.horizontal(spacing:alignment:content:)", expected: 0) {
                Benchmark.consume(Plain.Stack<Int>.horizontal(spacing: Self.spacing, alignment: .leading, content: 1))
            }
            Self.record("Layout.Stack.vertical(spacing:alignment:content:)", expected: 0) {
                Benchmark.consume(Plain.Stack<Int>.vertical(spacing: Self.spacing, alignment: .trailing, content: 1))
            }
            Self.record("Layout.Stack.map(_:)", expected: 0) {
                Benchmark.consume(Plain.Stack<Int>.map(Self.stack))
            }
            Self.record("Layout.Stack.map", expected: 0) {
                Benchmark.consume(Self.stack.map)
            }
            Self.record("Layout.Stack.Map.content(_:)", expected: 0) {
                Benchmark.consume(Self.stack.map.content { $0 + 1 })
            }
        }

        @Test
        func `flows`() {
            Self.record("Layout.Flow.Gaps.init(item:line:)", expected: 0) {
                Benchmark.consume(Plain.Flow<Int>.Gaps(item: Self.width, line: Self.height))
            }
            Self.record("Layout.Flow.Gaps.uniform(_:)", expected: 0) {
                Benchmark.consume(Plain.Flow<Int>.Gaps.uniform(Self.spacing))
            }
            Self.record("Layout.Flow.init(spacing:alignment:line:content:)", expected: 0) {
                Benchmark.consume(
                    Plain.Flow<Int>(spacing: .uniform(Self.spacing), alignment: .center, line: .bottom, content: 1)
                )
            }
            Self.record("Layout.Flow.init(spacing:content:)", expected: 0) {
                Benchmark.consume(Plain.Flow<Int>(spacing: .uniform(Self.spacing), content: 1))
            }
            Self.record("Layout.Flow.uniform(spacing:alignment:content:)", expected: 0) {
                Benchmark.consume(Plain.Flow<Int>.uniform(spacing: Self.spacing, alignment: .trailing, content: 1))
            }
            Self.record("Layout.Flow.map(_:)", expected: 0) {
                Benchmark.consume(Plain.Flow<Int>.map(Self.flow))
            }
            Self.record("Layout.Flow.map", expected: 0) {
                Benchmark.consume(Self.flow.map)
            }
            Self.record("Layout.Flow.Map.content(_:)", expected: 0) {
                Benchmark.consume(Self.flow.map.content { $0 + 1 })
            }
        }

        @Test
        func `grids`() {
            Self.record("Layout.Grid.Gaps.init(row:column:)", expected: 0) {
                Benchmark.consume(Plain.Grid<Int>.Gaps(row: Self.height, column: Self.width))
            }
            Self.record("Layout.Grid.Gaps.uniform(_:)", expected: 0) {
                Benchmark.consume(Plain.Grid<Int>.Gaps.uniform(Self.spacing))
            }
            Self.record("Layout.Grid.init(spacing:alignment:content:)", expected: 0) {
                Benchmark.consume(Plain.Grid<Int>(spacing: .uniform(Self.spacing), alignment: .top, content: 1))
            }
            Self.record("Layout.Grid.init(spacing:content:)", expected: 0) {
                Benchmark.consume(Plain.Grid<Int>(spacing: .uniform(Self.spacing), content: 1))
            }
            Self.record("Layout.Grid.uniform(spacing:alignment:content:)", expected: 0) {
                Benchmark.consume(Plain.Grid<Int>.uniform(spacing: Self.spacing, alignment: .bottom, content: 1))
            }
            Self.record("Layout.Grid.map(_:)", expected: 0) {
                Benchmark.consume(Plain.Grid<Int>.map(Self.grid))
            }
            Self.record("Layout.Grid.map", expected: 0) {
                Benchmark.consume(Self.grid.map)
            }
            Self.record("Layout.Grid.Map.content(_:)", expected: 0) {
                Benchmark.consume(Self.grid.map.content { $0 + 1 })
            }
        }

        @Test
        func `lazy grids`() {
            Self.record("Layout.Grid.Lazy.init(columns:spacing:content:)", expected: 0) {
                Benchmark.consume(Plain.Grid<Int>.Lazy(columns: .count(2), spacing: Self.spacing, content: 1))
            }
            Self.record("Layout.Grid.Lazy.columns(_:spacing:content:)", expected: 0) {
                Benchmark.consume(Plain.Grid<Int>.Lazy.columns(Cardinal(2), spacing: .uniform(Self.spacing), content: 1))
            }
            Self.record("Layout.Grid.Lazy.uniform(columns:spacing:content:)", expected: 0) {
                Benchmark.consume(Plain.Grid<Int>.Lazy.uniform(columns: Cardinal(2), spacing: Self.spacing, content: 1))
            }
            Self.record("Layout.Grid.Lazy.map(_:)", expected: 0) {
                Benchmark.consume(Plain.Grid<Int>.Lazy.map(Self.lazy))
            }
            Self.record("Layout.Grid.Lazy.map", expected: 0) {
                Benchmark.consume(Self.lazy.map)
            }
            Self.record("Layout.Grid.Lazy.Map.content(_:)", expected: 0) {
                Benchmark.consume(Self.lazy.map.content { $0 + 1 })
            }
        }

        @Test
        func `line boxes`() {
            Self.record("Layout.Line.Box.init(ascender:descender:height:)", expected: 0) {
                Benchmark.consume(Plain.Line.Box(ascender: 8.0, descender: 2.0, height: 12.0))
            }
        }
    }
#endif
