import Property
import Property_Test_Support
import Testing

enum `Property.Inout Tests` {}

extension `Property.Inout Tests` {
    @Suite
    struct `Inout properties give access to their base` {
    }
}

extension `Property.Inout Tests`.`Inout properties give access to their base` {

    @Test
    func `init from inout base enables value reads`() {
        var box = Box(value: 200)
        let accessor = Property::Property<Box.Inspect, Box>.Inout(&box)
        let value = accessor.base.value.value

        #expect(value == 200)
    }

    @Test
    func `writes through an inout property land in the host`() {
        var box = Box(value: 200)
        do {
            let accessor = Property::Property<Box.Inspect, Box>.Inout(&box)
            accessor.base.value.value = 300
        }
        #expect(box.value == 300)
    }
}
