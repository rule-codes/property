import Property
import Property_Test_Support
import Testing

private typealias _PropertyIsCopyable = Require.Copyable<Property::Property<Phantom, Int>>
private typealias _PropertyIsSendable = Require.Sendable<Property::Property<Phantom, Int>>

enum `Property Tests` {}

extension `Property Tests` {
    @Suite
    struct `Owned property access preserves values and phantom domains` {
    }
}

extension `Property Tests`.`Owned property access preserves values and phantom domains` {
    @Suite struct `Owned properties retain underlying values and nested tags` {}

    @Suite struct `No owned property boundary cases are defined` {}

    @Suite struct `Property operations preserve domain isolation and mutation order` {}
}

extension `Property Tests`.`Owned property access preserves values and phantom domains`.`Owned properties retain underlying values and nested tags` {

    @Test
    func `Owned property construction preserves its base value`() {
        var property = Property::Property<Phantom, Int>(42)
        #expect(property.base == 42)

        property.base = 100
        #expect(property.base == 100)
    }

    @Test
    func `Phantom parameters hold no storage`() {
        #expect(MemoryLayout<Property::Property<Phantom, Int>>.size == MemoryLayout<Int>.size)
        #expect(MemoryLayout<Property::Property<Phantom, Int>.Typed<String>>.size == MemoryLayout<Int>.size)
        #expect(
            MemoryLayout<Property::Property<Phantom, Box>.Borrow.Typed<Int>.Valued<3>>.size
                == MemoryLayout<Property::Property<Phantom, Box>.Borrow>.size
        )
        #expect(
            MemoryLayout<Property::Property<Phantom, Box>.Inout.Typed<Int>.Valued<2>.Valued<5>>.size
                == MemoryLayout<Property::Property<Phantom, Box>.Inout>.size
        )
    }

    @Test
    func `Two tags over one base hold the same value`() {
        let push = Property::Property<Container<Int>.Push, Int>(7)
        let pop = Property::Property<Container<Int>.Pop, Int>(7)
        #expect(push.base == pop.base)
    }

    @Test
    func `A property holds its base by value`() {
        let original = Property::Property<Phantom, Int>(1)
        var copy = original
        copy.base = 2
        #expect(original.base == 1)
        #expect(copy.base == 2)
    }

    @Test
    func `A mutation reaches the host only when its modify accessor writes the base back`() {
        var tally = Tally()
        tally.discarding.increment()
        #expect(tally.count == 0)
        tally.keeping.increment()
        #expect(tally.count == 1)
    }

    @Test
    func `nested phantom tags compile`() {
        var container = Container(1, 2, 3)
        container.merge.from(Container(4, 5))
        #expect(container.count == 3)
    }
}

extension `Property Tests`.`Owned property access preserves values and phantom domains`.`Property operations preserve domain isolation and mutation order` {

    @Test
    func `Phantom tag extensions remain isolated to their tag`() {
        var container = Container(1, 2, 3)

        container.push.back(4)
        #expect(container.count == 4)

        let popped = container.pop.back()
        #expect(popped == 4)
        #expect(container.count == 3)
    }

    @Test
    func `modify defer pattern preserves state`() {
        var container = Container(10, 20, 30)

        container.push.back(40)
        container.push.back(50)

        #expect(container.count == 5)
        #expect(container.peek() == 50)
    }

    @Test
    func `Sequential property operations preserve the resulting state`() {
        var container = Container<Int>()

        container.push.back(1)
        container.push.back(2)
        container.push.back(3)
        #expect(container.count == 3)

        #expect(container.pop.back() == 3)
        #expect(container.pop.back() == 2)
        #expect(container.count == 1)

        container.push.back(4)
        #expect(container.pop.back() == 4)
        #expect(container.pop.back() == 1)
        #expect(container.isEmpty)
    }
}

struct Tally {
    var count = 0

    enum Discarding {}
    enum Keeping {}
}

extension Tally {
    var discarding: Property::Property<Discarding, Tally> {
        _read { yield Property::Property(self) }
        _modify {
            var property = Property::Property<Discarding, Tally>(self)
            yield &property
        }
    }

    var keeping: Property::Property<Keeping, Tally> {
        _read { yield Property::Property(self) }
        _modify {
            var property = Property::Property<Keeping, Tally>(self)
            defer { self = property.base }
            yield &property
        }
    }
}

extension Property::Property where Base == Tally {
    mutating func increment() {
        base.count += 1
    }
}
