package struct Container<Element>: Copyable where Element: Copyable {
    internal var storage: [Element]

    package init(_ elements: Element...) {
        self.storage = elements
    }
}

extension Container {
    package var count: Int {
        self.storage.count
    }

    package var isEmpty: Bool {
        self.storage.isEmpty
    }

    package func peek() -> Element? {
        self.storage.last
    }
}

extension Container {
    package enum Push {}
    package enum Pop {}

    package enum Merge {

        package enum Keep {}
    }
    package enum ForEach {}
}

extension Container {
    package var push: Property::Property<Push, Container<Element>> {
        _read { yield Property::Property(self) }
        _modify {
            var property: Property::Property<Push, Container<Element>> = Property::Property(self)
            self = Container()
            defer { self = property.base }
            yield &property
        }
    }

    package var pop: Property::Property<Pop, Container<Element>> {
        _read { yield Property::Property(self) }
        _modify {
            var property: Property::Property<Pop, Container<Element>> = Property::Property(self)
            self = Container()
            defer { self = property.base }
            yield &property
        }
    }

    package var merge: Property::Property<Merge.Keep, Container<Element>> {
        _read { yield Property::Property(self) }
        _modify {
            var property: Property::Property<Merge.Keep, Container<Element>> = Property::Property(self)
            self = Container()
            defer { self = property.base }
            yield &property
        }
    }
}

extension Property::Property where Tag == Container<Int>.Push, Base == Container<Int> {

    package mutating func back(_ element: Int) {
        self.base.storage.append(element)
    }
}

extension Property::Property where Tag == Container<Int>.Pop, Base == Container<Int> {

    package mutating func back() -> Int {
        self.base.storage.removeLast()
    }
}

extension Property::Property where Tag == Container<Int>.Merge.Keep, Base == Container<Int> {

    package mutating func from(_ other: borrowing Container<Int>) {
        _ = other.count
    }
}

extension Container where Element: Copyable {
    package var forEach: Property::Property<ForEach, Container<Element>>.Consume<Element> {
        _read {
            yield Property::Property<ForEach, Container<Element>>.Consume<Element>(self)
        }
        mutating _modify {
            var property = Property::Property<ForEach, Container<Element>>.Consume<Element>(self)
            self = Container<Element>()
            defer {
                if let restored = property.restore() {
                    self = restored
                }
            }
            yield &property
        }
    }
}

extension Property::Property.Consume
where Tag == Container<Element>.ForEach, Base == Container<Element>, Element: Copyable {
    package func callAsFunction(_ body: (Element) -> Void) {
        guard let base = borrow() else { return }
        for element in base.storage { body(element) }
    }

    package mutating func consuming(_ body: (Element) -> Void) {
        guard let base = consume() else { return }
        for element in base.storage { body(element) }
    }
}
