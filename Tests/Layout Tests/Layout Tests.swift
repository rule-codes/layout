import Testing

@testable import Layout

@Suite
struct `Layout Tests` {
    @Test
    func `Layout is a namespace`() {

        let _: Layout<Double, Plane>.Type = Layout<Double, Plane>.self
    }

    @Test
    func `Layout provides type aliases`() {

        let _: TestLayout.Width.Type = TestLayout.Width.self
        let _: TestLayout.Height.Type = TestLayout.Height.self
        let _: TestLayout.Spacing.Type = TestLayout.Spacing.self
        let _: TestLayout.Size.Type = TestLayout.Size.self
    }
}
