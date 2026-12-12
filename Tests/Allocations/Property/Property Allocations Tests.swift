#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Property
    import Testing

    extension Allocations {
        enum Label {}

        typealias Counted = Property<Label, Swift.Int>

        // WHY: never mutated after init; the count reads it so the call is not folded at compile time.
        nonisolated(unsafe) static let number = 7
        // WHY: never mutated after init; the count reads it so the call is not folded at compile time.
        nonisolated(unsafe) static let state = Counted.Consume<Swift.Int>.State(7)

        @Test
        func `Property::Property.Borrow.init(_:)`() {
            Self.record("Property::Property.Borrow.init(_:)", expected: 0) {
                let borrow = Counted.Borrow(Self.number)
                Benchmark.consume(borrow.base.value)
            }
        }

        @Test
        func `Property::Property.Borrow.base`() {
            let borrow = Counted.Borrow(Self.number)
            Self.record("Property::Property.Borrow.base", expected: 0) { Benchmark.consume(borrow.base.value) }
        }

        @Test
        func `Property::Property.Borrow.Typed.init(_:)`() {
            Self.record("Property::Property.Borrow.Typed.init(_:)", expected: 0) {
                let borrow = Counted.Borrow.Typed<Swift.Int>(Self.number)
                Benchmark.consume(borrow.base.value)
            }
        }

        @Test
        func `Property::Property.Borrow.Typed.base`() {
            let borrow = Counted.Borrow.Typed<Swift.Int>(Self.number)
            Self.record("Property::Property.Borrow.Typed.base", expected: 0) { Benchmark.consume(borrow.base.value) }
        }

        @Test
        func `Property::Property.Borrow.Typed.Valued.init(_:)`() {
            Self.record("Property::Property.Borrow.Typed.Valued.init(_:)", expected: 0) {
                let borrow = Counted.Borrow.Typed<Swift.Int>.Valued<2>(Self.number)
                Benchmark.consume(borrow.base.value)
            }
        }

        @Test
        func `Property::Property.Borrow.Typed.Valued.base`() {
            let borrow = Counted.Borrow.Typed<Swift.Int>.Valued<2>(Self.number)
            Self.record("Property::Property.Borrow.Typed.Valued.base", expected: 0) { Benchmark.consume(borrow.base.value) }
        }

        @Test
        func `Property::Property.Inout.init(_:)`() {
            var number = Self.number
            Self.record("Property::Property.Inout.init(_:)", expected: 0) {
                let access = Counted.Inout(&number)
                Benchmark.consume(access.base.value)
            }
        }

        @Test
        func `Property::Property.Inout.base`() {
            var number = Self.number
            Self.record("Property::Property.Inout.base", expected: 0) {
                let access = Counted.Inout(&number)
                Benchmark.consume(access.base.value)
            }
        }

        @Test
        func `Property::Property.Inout.Typed.init(_:)`() {
            var number = Self.number
            Self.record("Property::Property.Inout.Typed.init(_:)", expected: 0) {
                let access = Counted.Inout.Typed<Swift.Int>(&number)
                Benchmark.consume(access.base.value)
            }
        }

        @Test
        func `Property::Property.Inout.Typed.base`() {
            var number = Self.number
            Self.record("Property::Property.Inout.Typed.base", expected: 0) {
                let access = Counted.Inout.Typed<Swift.Int>(&number)
                Benchmark.consume(access.base.value)
            }
        }

        @Test
        func `Property::Property.Inout.Typed.Valued.init(_:)`() {
            var number = Self.number
            Self.record("Property::Property.Inout.Typed.Valued.init(_:)", expected: 0) {
                let access = Counted.Inout.Typed<Swift.Int>.Valued<2>(&number)
                Benchmark.consume(access.base.value)
            }
        }

        @Test
        func `Property::Property.Inout.Typed.Valued.base`() {
            var number = Self.number
            Self.record("Property::Property.Inout.Typed.Valued.base", expected: 0) {
                let access = Counted.Inout.Typed<Swift.Int>.Valued<2>(&number)
                Benchmark.consume(access.base.value)
            }
        }

        @Test
        func `Property::Property.Inout.Typed.Valued.Valued.init(_:)`() {
            var number = Self.number
            Self.record("Property::Property.Inout.Typed.Valued.Valued.init(_:)", expected: 0) {
                let access = Counted.Inout.Typed<Swift.Int>.Valued<2>.Valued<3>(&number)
                Benchmark.consume(access.base.value)
            }
        }

        @Test
        func `Property::Property.Inout.Typed.Valued.Valued.base`() {
            var number = Self.number
            Self.record("Property::Property.Inout.Typed.Valued.Valued.base", expected: 0) {
                let access = Counted.Inout.Typed<Swift.Int>.Valued<2>.Valued<3>(&number)
                Benchmark.consume(access.base.value)
            }
        }

        @Test
        func `Property::Property.Consume.init(state:)`() {
            Self.record("Property::Property.Consume.init(state:)", expected: 0) {
                let consume = Counted.Consume<Swift.Int>(state: Self.state)
                Benchmark.consume(consume.isConsumed)
            }
        }

        @Test
        func `Property::Property.Consume.consume()`() {
            var consume = Counted.Consume<Swift.Int>(state: Self.state)
            Self.record("Property::Property.Consume.consume()", expected: 0) { Benchmark.consume(consume.consume()) }
        }
    }
#endif
