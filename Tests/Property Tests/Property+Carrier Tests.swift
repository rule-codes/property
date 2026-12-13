import Property
import Testing

private enum Fixture {}

enum `Property+Carrier Tests` {}

extension `Property+Carrier Tests` {
    @Suite
    struct `Property carriers preserve their underlying representation` {
        @Test
        func `Property exposes its underlying value through Carrier`() {
            let property = Property::Property<Fixture, Int>(42)
            #expect(property.underlying == 42)
        }

        @Test
        func `Property's Carrier underlying is its base and its domain is its tag`() {
            let property = Property::Property<Fixture, Int>(42)
            #expect(property.underlying == property.base)
            #expect(Property::Property<Fixture, Int>.Domain.self == Fixture.self)
            #expect(Property::Property<Fixture, Int>.Underlying.self == Int.self)
        }

        @Test
        func `Carrier's initialiser makes a property from its underlying value`() {
            func make<Value: Carrier.`Protocol`>(
                _: Value.Type,
                underlying: consuming Value.Underlying
            ) -> Value {
                Value(underlying)
            }

            let property = make(Property::Property<Fixture, Int>.self, underlying: 42)
            #expect(property.base == 42)
        }
    }
}
