public import Ownership
public import Tagged

extension Property::Property.Borrow where Base: ~Copyable {

    @safe
    public struct Valued<Element: ~Copyable, let n: Int>: ~Copyable, ~Escapable {
        @usableFromInline
        internal var _storage: Tagged<Tag, Ownership.Borrow<Base>>

        @inlinable
        @_lifetime(borrow base)
        public init(_ base: borrowing Base) {
            self._storage = Tagged(_unchecked: Ownership.Borrow(borrowing: base))
        }
    }
}

extension Property::Property.Borrow.Valued where Base: ~Copyable, Element: ~Copyable {

    @inlinable
    public var base: Ownership.Borrow<Base> {
        @_lifetime(borrow self)
        _read { yield _storage.underlying }
    }
}
