#if !hasFeature(Embedded)
    public import Synchronization
#endif

#if !hasFeature(Embedded)
#else
    @usableFromInline
    internal final class _UnsynchronizedBox<Value: ~Copyable> {
        @usableFromInline
        internal var _value: Value

        @inlinable
        internal init(_ value: consuming Value) {
            self._value = value
        }
    }

    extension _UnsynchronizedBox where Value: ~Copyable {
        @inlinable
        internal func withLock<Result: ~Copyable, E: Swift::Error>(
            _ body: (inout Value) throws(E) -> Result
        ) throws(E) -> Result {
            try body(&_value)
        }
    }
#endif

extension Property::Property.Consume where Base: Copyable {

    public final class State {

        #if !hasFeature(Embedded)
            // swift-linter:disable:next lock without reason
            // REASON: borrow, consume and restore are synchronous and may run on any thread; consume must read
            // and clear the base as one step so that only one caller takes it.
            @usableFromInline
            internal let _storage: Mutex<Storage>
        #else
            @usableFromInline
            internal let _storage: _UnsynchronizedBox<Storage>
        #endif

        @inlinable
        public init(_ base: consuming Base) {
            #if !hasFeature(Embedded)
                self._storage = Mutex(Storage(base: base))
            #else
                self._storage = _UnsynchronizedBox(Storage(base: base))
            #endif
        }
    }
}

#if !hasFeature(Embedded)
    extension Property::Property.Consume.State: Swift::Sendable where Base: Swift::Sendable {}
#endif

extension Property::Property.Consume.State {

    @inlinable
    public var isConsumed: Bool {
        _storage.withLock { $0.consumed }
    }

    @inlinable
    public func borrow() -> Base? {
        _storage.withLock { $0.base }
    }

    @inlinable
    package func consume() -> Base? {
        _storage.withLock { storage in
            guard let base = storage.base else { return nil }
            storage.consumed = true
            storage.base = nil
            return base
        }
    }

    @inlinable
    package func restore() -> Base? {
        _storage.withLock { storage in
            storage.consumed ? nil : storage.base
        }
    }
}
