#if Boundary
    import Boundary
    import Layout
    import Testing

    @Suite
    struct `Boundary.Corner Tests` {

        @Test
        func `left to right layout corners map to physical corners`() {
            #expect(Boundary.Corner(.top(.leading), direction: .leftToRight) == .topLeft)
            #expect(Boundary.Corner(.top(.trailing), direction: .leftToRight) == .topRight)
            #expect(Boundary.Corner(.bottom(.leading), direction: .leftToRight) == .bottomLeft)
            #expect(Boundary.Corner(.bottom(.trailing), direction: .leftToRight) == .bottomRight)
        }

        @Test
        func `right to left layout corners reverse horizontal mapping`() {
            #expect(Boundary.Corner(.top(.leading), direction: .rightToLeft) == .topRight)
            #expect(Boundary.Corner(.top(.trailing), direction: .rightToLeft) == .topLeft)
            #expect(Boundary.Corner(.bottom(.leading), direction: .rightToLeft) == .bottomRight)
            #expect(Boundary.Corner(.bottom(.trailing), direction: .rightToLeft) == .bottomLeft)
        }
    }
#endif
