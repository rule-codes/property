extension Property::Property.Consume.State {
    @usableFromInline
    // swift-linter:disable:next unchecked sendable without reason
    // REASON: Storage is reached only through State's Mutex, which owns every mutable field; the conformance
    // lets the Mutex take a Base that is not Sendable.
    internal struct Storage: @unchecked Swift::Sendable {
        @usableFromInline
        internal var base: Base?

        @usableFromInline
        internal var consumed: Bool

        @usableFromInline
        internal init(base: consuming Base) {
            self.base = base
            self.consumed = false
        }
    }
}
