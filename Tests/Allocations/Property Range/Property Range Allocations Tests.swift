#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Property
    import Property_Range
    import Testing

    extension Allocations {
        // WHY: never mutated after init; the count reads it so the call is not folded at compile time.
        nonisolated(unsafe) static let span = 0..<8

        @Test
        func `Property.bounds(_:)`() {
            Self.record("Property.bounds(_:)", expected: 0) { Benchmark.consume(Self.span.map.bounds { $0 * 2 }) }
        }

        @Test
        func `Property.callAsFunction(_: (Bound) throws(E) -> Bool)`() {
            Self.record("Property.callAsFunction(_: (Bound) throws(E) -> Bool)", expected: 1) {
                Benchmark.consume(Self.span.filter { $0 > 2 })
                Benchmark.consume(Self.span.contains { $0 == 5 })
                Benchmark.consume(Self.span.first { $0 > 5 })
                Benchmark.consume(Self.span.allSatisfy { $0 >= 0 })
            }
        }

        @Test
        func `Property.callAsFunction(_: (Bound) throws(E) -> T)`() {
            Self.record("Property.callAsFunction(_: (Bound) throws(E) -> T)", expected: 1) {
                Benchmark.consume(Self.span.map { $0 * 2 })
            }
        }

        @Test
        func `Property.callAsFunction(_: (Bound) throws(E) -> T?)`() {
            Self.record("Property.callAsFunction(_: (Bound) throws(E) -> T?)", expected: 1) {
                Benchmark.consume(Self.span.compactMap { $0 > 2 ? $0 : nil })
            }
        }

        @Test
        func `Property.callAsFunction(_: (Bound) throws(E) -> Void)`() {
            Self.record("Property.callAsFunction(_: (Bound) throws(E) -> Void)", expected: 0) {
                Self.span.forEach { Benchmark.consume($0) }
            }
        }

        @Test
        func `Property.callAsFunction(_:_:)`() {
            Self.record("Property.callAsFunction(_:_:)", expected: 0) { Benchmark.consume(Self.span.reduce(0) { $0 + $1 }) }
        }
    }
#endif
