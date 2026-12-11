import Ownership
import Property
import Tagged
import Testing

@Suite
struct `Property.Inout Tests` {
    @Suite struct Unit {}
}

extension `Property.Inout Tests`.Unit {

    @Test
    func `init from inout base enables value reads`() {
        var box = Box(value: 200)
        let accessor = Property<Box.Inspect, Box>.Inout(&box)
        let value = accessor.base.value.value

        #expect(value == 200)
    }
}
