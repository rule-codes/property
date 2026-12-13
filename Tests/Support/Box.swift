package struct Box: ~Copyable {
    package var value: Int
    package var storage: (Int, Int, Int, Int)

    package init(value: Int) {
        self.value = value
        self.storage = (1, 2, 3, 4)
    }
}

extension Box {
    package enum Inspect {}
    package enum Borrow {}
}

extension Box {
    package var inspect: Property::Property<Inspect, Box>.Borrow {
        _read {
            yield Property::Property<Inspect, Box>.Borrow(self)
        }
    }

    package var borrow: Property::Property<Borrow, Box>.Borrow {
        _read {
            yield Property::Property<Borrow, Box>.Borrow(self)
        }
    }
}

extension Property::Property.Borrow where Tag == Box.Inspect, Base == Box {
    package var current: Int {
        self.base.value.value
    }

    package var first: Int {
        self.base.value.storage.0
    }
}

extension Property::Property.Borrow where Tag == Box.Borrow, Base == Box {
    package var current: Int {
        self.base.value.value
    }

    package var first: Int {
        self.base.value.storage.0
    }
}
