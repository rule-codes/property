extension Slice.Inline where Element: ~Copyable {
    package struct Inner<let m: Int>: ~Copyable {
        package var count: Int

        package init(count: Int) { self.count = count }
    }
}

extension Slice.Inline.Inner where Element: ~Copyable {
    package enum Access {}
}

extension Slice.Inline.Inner where Element: ~Copyable {
    package var access: Property::Property<Access, Slice<Element>.Inline<n>.Inner<m>>.Inout.Typed<Element>.Valued<n>.Valued<m> {
        mutating _read {
            yield Property::Property<Access, Slice<Element>.Inline<n>.Inner<m>>.Inout.Typed<Element>.Valued<n>.Valued<m>(&self)
        }
        mutating _modify {
            var accessor = Property::Property<Access, Slice<Element>.Inline<n>.Inner<m>>.Inout.Typed<Element>.Valued<n>.Valued<m>(&self)
            yield &accessor
        }
    }
}

extension Property::Property.Inout.Typed.Valued.Valued
where
    Tag == Slice<Int>.Inline<n>.Inner<m>.Access,
    Base == Slice<Int>.Inline<n>.Inner<m>,
    Element == Int
{
    package var size: Int {
        self.base.value.count
    }

    package var outer: Int { n }
    package var inner: Int { m }

    package mutating func resize(to newCount: Int) {
        self.base.value.count = newCount
    }
}
