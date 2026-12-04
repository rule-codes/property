extension Slice where Element: ~Copyable {
    public struct Inline<let n: Int>: ~Copyable {
        public var count: Int

        public init(count: Int) { self.count = count }
    }
}

extension Slice.Inline where Element: ~Copyable {
    public enum Access {}
    public enum Inspect {}
}

extension Slice.Inline where Element: ~Copyable {
    public var access: Property::Property<Access, Slice<Element>.Inline<n>>.Inout.Valued<Element, n> {
        mutating _read {
            yield Property::Property<Access, Slice<Element>.Inline<n>>.Inout.Valued<Element, n>(&self)
        }
        mutating _modify {
            var accessor = Property::Property<Access, Slice<Element>.Inline<n>>.Inout.Valued<Element, n>(&self)
            yield &accessor
        }
    }

    public var inspect: Property::Property<Inspect, Slice<Element>.Inline<n>>.Borrow.Valued<Element, n> {
        mutating _read {
            yield Property::Property<Inspect, Slice<Element>.Inline<n>>.Borrow.Valued<Element, n>(self)
        }
    }
}

extension Property::Property.Inout.Valued
where Tag == Slice<Int>.Inline<n>.Access, Base == Slice<Int>.Inline<n>, Element == Int {
    public var size: Int {
        self.base.value.count
    }

    public var capacity: Int { n }

    public mutating func resize(to newCount: Int) {
        self.base.value.count = newCount
    }
}

extension Property::Property.Borrow.Valued
where Tag == Slice<Int>.Inline<n>.Inspect, Base == Slice<Int>.Inline<n>, Element == Int {
    public var size: Int {
        self.base.value.count
    }

    public var capacity: Int { n }
}
