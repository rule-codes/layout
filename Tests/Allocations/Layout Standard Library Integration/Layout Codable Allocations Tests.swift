#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cardinal
    import Foundation
    import Geometry
    import Layout
    import Layout_Standard_Library_Integration
    import Testing

    extension Allocations {
        enum Plane {}
        typealias Plain = Layout<Double, Plane>

        static let spacing: Plain.Spacing = 8.0
        static let stack: Plain.Stack<Int> = .vertical(spacing: spacing, content: 1)
        static let flow: Plain.Flow<Int> = .uniform(spacing: spacing, content: 1)
        static let grid: Plain.Grid<Int> = .uniform(spacing: spacing, content: 1)
        static let lazy: Plain.Grid<Int>.Lazy = .uniform(columns: Cardinal(3), spacing: spacing, content: 1)
        static let encoded = (
            stack: try! JSONEncoder().encode(stack),
            flow: try! JSONEncoder().encode(flow),
            flowGaps: try! JSONEncoder().encode(flow.spacing),
            grid: try! JSONEncoder().encode(grid),
            gridGaps: try! JSONEncoder().encode(grid.spacing),
            lazy: try! JSONEncoder().encode(lazy)
        )

        @Test
        func `encoding`() {
            let encoder = JSONEncoder()
            Self.record("Layout.Stack.encode(to:)", expected: 26) {
                Benchmark.consume(try? encoder.encode(Self.stack))
            }
            Self.record("Layout.Flow.encode(to:)", expected: 39) {
                Benchmark.consume(try? encoder.encode(Self.flow))
            }
            Self.record("Layout.Flow.Gaps.encode(to:)", expected: 10) {
                Benchmark.consume(try? encoder.encode(Self.flow.spacing))
            }
            Self.record("Layout.Grid.encode(to:)", expected: 39) {
                Benchmark.consume(try? encoder.encode(Self.grid))
            }
            Self.record("Layout.Grid.Gaps.encode(to:)", expected: 10) {
                Benchmark.consume(try? encoder.encode(Self.grid.spacing))
            }
            Self.record("Layout.Grid.Lazy.encode(to:)", expected: 26) {
                Benchmark.consume(try? encoder.encode(Self.lazy))
            }
        }

        @Test
        func `decoding`() {
            let decoder = JSONDecoder()
            Self.record("Layout.Stack.init(from:)", expected: 29) {
                Benchmark.consume(try? decoder.decode(Plain.Stack<Int>.self, from: Self.encoded.stack))
            }
            Self.record("Layout.Flow.init(from:)", expected: 42) {
                Benchmark.consume(try? decoder.decode(Plain.Flow<Int>.self, from: Self.encoded.flow))
            }
            Self.record("Layout.Flow.Gaps.init(from:)", expected: 14) {
                Benchmark.consume(try? decoder.decode(Plain.Flow<Int>.Gaps.self, from: Self.encoded.flowGaps))
            }
            Self.record("Layout.Grid.init(from:)", expected: 42) {
                Benchmark.consume(try? decoder.decode(Plain.Grid<Int>.self, from: Self.encoded.grid))
            }
            Self.record("Layout.Grid.Gaps.init(from:)", expected: 14) {
                Benchmark.consume(try? decoder.decode(Plain.Grid<Int>.Gaps.self, from: Self.encoded.gridGaps))
            }
            Self.record("Layout.Grid.Lazy.init(from:)", expected: 30) {
                Benchmark.consume(try? decoder.decode(Plain.Grid<Int>.Lazy.self, from: Self.encoded.lazy))
            }
        }
    }
#endif
