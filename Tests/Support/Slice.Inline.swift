extension Slice where Element: ~Copyable {
    package struct Inline<let n: Int>: ~Copyable {
        package var count: Int

        package init(count: Int) { self.count = count }
    }
}

extension Slice.Inline where Element: ~Copyable {
    package enum Access {}
    package enum Inspect {}
}

extension Slice.Inline where Element: ~Copyable {
    package var access: Property::Property<Access, Slice<Element>.Inline<n>>.Inout.Typed<Element>.Valued<n> {
        mutating _read {
            yield Property::Property<Access, Slice<Element>.Inline<n>>.Inout.Typed<Element>.Valued<n>(&self)
        }
        mutating _modify {
            var accessor = Property::Property<Access, Slice<Element>.Inline<n>>.Inout.Typed<Element>.Valued<n>(&self)
            yield &accessor
        }
    }

    package var inspect: Property::Property<Inspect, Slice<Element>.Inline<n>>.Borrow.Typed<Element>.Valued<n> {
        mutating _read {
            yield Property::Property<Inspect, Slice<Element>.Inline<n>>.Borrow.Typed<Element>.Valued<n>(self)
        }
    }
}

extension Property::Property.Inout.Typed.Valued
where Tag == Slice<Int>.Inline<n>.Access, Base == Slice<Int>.Inline<n>, Element == Int {
    package var size: Int {
        self.base.value.count
    }

    package var capacity: Int { n }

    package mutating func resize(to newCount: Int) {
        self.base.value.count = newCount
    }
}

extension Property::Property.Borrow.Typed.Valued
where Tag == Slice<Int>.Inline<n>.Inspect, Base == Slice<Int>.Inline<n>, Element == Int {
    package var size: Int {
        self.base.value.count
    }

    package var capacity: Int { n }
}
