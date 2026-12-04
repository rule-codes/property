public import Ownership
public import Tagged

extension Property::Property.Inout where Base: ~Copyable {

    @safe
    public struct Bivalued<Element: ~Copyable, let n: Int, let m: Int>: ~Copyable, ~Escapable {
        @usableFromInline
        internal var _storage: Tagged<Tag, Ownership.Inout<Base>>

        @_transparent
        @_lifetime(&base)
        public init(_ base: inout Base) {
            self._storage = Tagged(_unchecked: Ownership.Inout(mutating: &base))
        }
    }
}

extension Property::Property.Inout.Bivalued where Base: ~Copyable, Element: ~Copyable {

    @inlinable
    public var base: Ownership.Inout<Base> {
        @_lifetime(borrow self)
        _read { yield _storage.underlying }
    }
}
