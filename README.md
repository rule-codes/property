# property

Use this package to give a type namespaced operations such as range.map.bounds { $0 * 2 } or container.forEach.consuming { … }: declare an empty tag type per namespace, return a Property::Property<Tag, Base> (or one of its nested accessors) from a computed property, and write the operations as extensions constrained on Tag and Base.

Class: atom.

## Products

- `Property` (library)
- `Property Test Support` (library)
- `Property Range` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Property

- `Property` (struct)
- `Property.Borrow` (struct)
- `Property.Borrow.Typed` (struct)
- `Property.Borrow.Typed.Valued` (struct)
- `Property.Consume` (struct)
- `Property.Consume.State` (class)
- `Property.Domain` (typealias)
- `Property.Inout` (struct)
- `Property.Inout.Typed` (struct)
- `Property.Inout.Typed.Valued` (struct)
- `Property.Inout.Typed.Valued.Valued` (struct)
- `Property.Typed` (struct)
- `Property.Underlying` (typealias)

### Property_Range

- `Range.AllSatisfy` (enum)
- `Range.CompactMap` (enum)
- `Range.Contains` (enum)
- `Range.Filter` (enum)
- `Range.First` (enum)
- `Range.ForEach` (enum)
- `Range.Map` (enum)
- `Range.Reduce` (enum)

### Property_Test_Support

- `Box` (struct)
- `Box.Borrow` (enum)
- `Box.Inspect` (enum)
- `Container` (struct)
- `Container.ForEach` (enum)
- `Container.Merge` (enum)
- `Container.Merge.Keep` (enum)
- `Container.Pop` (enum)
- `Container.Push` (enum)
- `Phantom` (enum)
- `Require` (enum)
- `Require.Copyable` (enum)
- `Require.Sendable` (enum)
- `Slice` (struct)
- `Slice.Access` (enum)
- `Slice.Borrow` (enum)
- `Slice.Inline` (struct)
- `Slice.Inline.Access` (enum)
- `Slice.Inline.Inner` (struct)
- `Slice.Inline.Inner.Access` (enum)
- `Slice.Inline.Inspect` (enum)
- `Slice.Peek` (enum)
