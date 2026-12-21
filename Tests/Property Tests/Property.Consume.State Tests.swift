import Dispatch
import Property
import Property_Test_Support
import Synchronization
import Testing

private typealias _StateIsSendable = Require.Sendable<Property::Property<Phantom, Int>.Consume<Int>.State>

enum `Property.Consume.State Tests` {}

extension `Property.Consume.State Tests` {
    @Suite
    struct `Shared property state keeps consumption and stored values consistent` {
    }
}

extension `Property.Consume.State Tests`.`Shared property state keeps consumption and stored values consistent` {
    @Suite struct `Consumption state preserves its initial value and Sendable constraint` {}

    @Suite struct `Concurrent consumption never exposes a torn shared state` {}

    @Suite struct `Consumption is visible to accessors sharing the same state` {}
}

private func `F-003 torn-state mega-trial`(groups: Int, readerCount: Int, spin: Int) -> Bool {
    let tornObserved = Atomic<Bool>(false)
    let group = DispatchGroup()

    for _ in 0..<groups {
        let state = Property::Property<Phantom, Int>.Consume<Int>.State(1)
        // SAFETY: a Mutex, not an actor: operating system threads take turns on a noncopyable consumer; no atomic holds it.
        let consumerLock = Mutex(Property::Property<Phantom, Int>.Consume<Int>(state: state))
        let readyCount = Atomic<Int>(0)

        for _ in 0..<readerCount {
            group.enter()
            DispatchQueue.global(qos: .userInteractive).async {
                _ = readyCount.wrappingAdd(1, ordering: .relaxed)
                for _ in 0..<spin {
                    let consumed = state.isConsumed
                    let base = state.borrow()
                    if consumed && base != nil {
                        tornObserved.store(true, ordering: .relaxed)
                    }
                }
                group.leave()
            }
        }

        group.enter()
        DispatchQueue.global(qos: .userInteractive).async {
            while readyCount.load(ordering: .acquiring) < readerCount {}
            consumerLock.withLock { _ = $0.consume() }
            group.leave()
        }
    }

    group.wait()
    return tornObserved.load(ordering: .relaxed)
}

extension `Property.Consume.State Tests`.`Shared property state keeps consumption and stored values consistent`.`Concurrent consumption never exposes a torn shared state` {

    @Test(.timeLimit(.minutes(1)))
    func
        `concurrent consume never exposes a torn consumed-and-base state to a sibling sharing State`()
    {
        var tornObservedAcrossAttempts = false
        for _ in 0..<8 {
            if `F-003 torn-state mega-trial`(groups: 200, readerCount: 4, spin: 20_000) {
                tornObservedAcrossAttempts = true
                break
            }
        }
        #expect(tornObservedAcrossAttempts == false)
    }
}

extension `Property.Consume.State Tests`.`Shared property state keeps consumption and stored values consistent`.`Consumption state preserves its initial value and Sendable constraint` {

    @Test
    func `state init stores base and starts not consumed`() {
        let state = Property::Property<Phantom, Int>.Consume<Int>.State(99)

        #expect(state.isConsumed == false)
        #expect(state.borrow() == 99)
    }

    @Test
    func `state borrow returns base across repeated calls`() {
        let state = Property::Property<Phantom, Int>.Consume<Int>.State(7)

        #expect(state.borrow() == 7)
        #expect(state.borrow() == 7)
        #expect(state.borrow() == 7)
        #expect(state.isConsumed == false)
    }

    @Test
    func `State is Sendable exactly where Base is Sendable, not before and not after`() {
        #expect(Require.isSendable(Property::Property<Phantom, Int>.Consume<Int>.State.self) == true)
        #expect(
            Require.isSendable(Property::Property<Phantom, `Non-Sendable Element`>.Consume<Int>.State.self)
                == false
        )
    }
}

extension `Property.Consume.State Tests`.`Shared property state keeps consumption and stored values consistent`.`Consumption is visible to accessors sharing the same state` {

    @Test
    func `shared state reflects consumption across Consume instances`() {
        let state = Property::Property<Phantom, Int>.Consume<Int>.State(50)
        let observer = Property::Property<Phantom, Int>.Consume<Int>(state: state)
        var consumer = Property::Property<Phantom, Int>.Consume<Int>(state: state)

        let beforeConsume = observer.borrow()
        #expect(beforeConsume == 50)

        let taken = consumer.consume()
        #expect(taken == 50)

        let afterConsume = observer.borrow()
        let observerConsumed = observer.isConsumed
        let stateBorrow = state.borrow()
        let stateConsumed = state.isConsumed

        #expect(afterConsume == nil)
        #expect(observerConsumed)
        #expect(stateBorrow == nil)
        #expect(stateConsumed)
    }
}
