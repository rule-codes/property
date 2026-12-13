package struct Slice<Element: ~Copyable>: ~Copyable {
    package var count: Int

    package init(count: Int) {
        self.count = count
    }
}

extension Slice where Element: ~Copyable {
    package enum Peek {}
    package enum Borrow {}
    package enum Access {}
}

extension Slice where Element: ~Copyable {
    package var peek: Property::Property<Peek, Slice<Element>>.Borrow.Typed<Element> {
        _read {
            yield Property::Property<Peek, Slice<Element>>.Borrow.Typed(self)
        }
    }

    package var borrow: Property::Property<Borrow, Slice<Element>>.Borrow.Typed<Element> {
        _read {
            yield Property::Property<Borrow, Slice<Element>>.Borrow.Typed(self)
        }
    }

    package var access: Property::Property<Access, Slice<Element>>.Inout.Typed<Element> {
        mutating _read {
            yield Property::Property<Access, Slice<Element>>.Inout.Typed<Element>(&self)
        }
        mutating _modify {
            var accessor = Property::Property<Access, Slice<Element>>.Inout.Typed<Element>(&self)
            yield &accessor
        }
    }
}

extension Property::Property.Borrow.Typed where Tag == Slice<Int>.Peek, Base == Slice<Int> {
    package var size: Int {
        self.base.value.count
    }
}

extension Property::Property.Borrow.Typed where Tag == Slice<Int>.Borrow, Base == Slice<Int> {
    package var size: Int {
        self.base.value.count
    }
}

extension Property::Property.Inout.Typed where Tag == Slice<Int>.Access, Base == Slice<Int>, Element == Int {
    package var size: Int {
        self.base.value.count
    }

    package mutating func resize(to newCount: Int) {
        self.base.value.count = newCount
    }
}

extension Property::Property.Inout.Typed where Tag == Slice<Int>.Access, Base == Slice<Int>, Element == Int {

    package mutating func remove() {
        self.base.value.count -= 1
    }
}

extension Property::Property.Borrow.Typed where Tag == Slice<Int>.Peek, Base == Slice<Int> {

    package var isEmpty: Bool {
        self.base.value.count == 0
    }
}

extension Slice where Element == Int {

    @inlinable
    package mutating func drain() -> Int {
        var trips = 0
        while !self.peek.isEmpty {
            self.access.remove()
            trips += 1
            if trips > 100 { break }
        }
        return trips
    }
}
