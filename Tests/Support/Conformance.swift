package enum Require {}

extension Require {
    package enum Copyable<T: Swift::Copyable> {}

    package enum Sendable<T: ~Swift::Copyable & Swift::Sendable> {}
}

extension Require {

    package static func isSendable<T: ~Swift::Copyable>(_: T.Type) -> Bool { false }
    package static func isSendable<T: ~Swift::Copyable & Swift::Sendable>(_: T.Type) -> Bool { true }
}
