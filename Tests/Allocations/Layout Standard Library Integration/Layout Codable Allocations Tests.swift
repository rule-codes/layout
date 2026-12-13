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

        @Test
        func `encoding`() {
            let encoder = JSONEncoder()
            Self.record("Layout.Stack.encode(to:)", expected: 26) {
                do { Benchmark.consume(try encoder.encode(Self.stack)) } catch {}
            }
            Self.record("Layout.Flow.encode(to:)", expected: 39) {
                do { Benchmark.consume(try encoder.encode(Self.flow)) } catch {}
            }
            Self.record("Layout.Flow.Gaps.encode(to:)", expected: 10) {
                do { Benchmark.consume(try encoder.encode(Self.flow.spacing)) } catch {}
            }
            Self.record("Layout.Grid.encode(to:)", expected: 39) {
                do { Benchmark.consume(try encoder.encode(Self.grid)) } catch {}
            }
            Self.record("Layout.Grid.Gaps.encode(to:)", expected: 10) {
                do { Benchmark.consume(try encoder.encode(Self.grid.spacing)) } catch {}
            }
            Self.record("Layout.Grid.Lazy.encode(to:)", expected: 26) {
                do { Benchmark.consume(try encoder.encode(Self.lazy)) } catch {}
            }
        }

        @Test
        func `decoding`() throws {
            let encoder = JSONEncoder()
            let encoded = (
                stack: try encoder.encode(Self.stack),
                flow: try encoder.encode(Self.flow),
                flowGaps: try encoder.encode(Self.flow.spacing),
                grid: try encoder.encode(Self.grid),
                gridGaps: try encoder.encode(Self.grid.spacing),
                lazy: try encoder.encode(Self.lazy)
            )
            let decoder = JSONDecoder()
            Self.record("Layout.Stack.init(from:)", expected: 29) {
                do { Benchmark.consume(try decoder.decode(Plain.Stack<Int>.self, from: encoded.stack)) } catch {}
            }
            Self.record("Layout.Flow.init(from:)", expected: 42) {
                do { Benchmark.consume(try decoder.decode(Plain.Flow<Int>.self, from: encoded.flow)) } catch {}
            }
            Self.record("Layout.Flow.Gaps.init(from:)", expected: 14) {
                do { Benchmark.consume(try decoder.decode(Plain.Flow<Int>.Gaps.self, from: encoded.flowGaps)) } catch {}
            }
            Self.record("Layout.Grid.init(from:)", expected: 42) {
                do { Benchmark.consume(try decoder.decode(Plain.Grid<Int>.self, from: encoded.grid)) } catch {}
            }
            Self.record("Layout.Grid.Gaps.init(from:)", expected: 14) {
                do { Benchmark.consume(try decoder.decode(Plain.Grid<Int>.Gaps.self, from: encoded.gridGaps)) } catch {}
            }
            Self.record("Layout.Grid.Lazy.init(from:)", expected: 30) {
                do { Benchmark.consume(try decoder.decode(Plain.Grid<Int>.Lazy.self, from: encoded.lazy)) } catch {}
            }
        }
    }
#endif
