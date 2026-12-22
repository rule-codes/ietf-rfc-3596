#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import IETF_RFC_3596
    import Testing

    extension Allocations {
        @Test
        func `IETF RFC 3596 AAAA serializes into the buffer it is given`() {
            let record = IETF.RFC.`3596`.AAAA(
                address: IETF.RFC.`4291`.IPv6.Address(0x2001, 0x0db8, 0, 0, 0, 0, 0, 1)
            )
            var buffer: [Byte] = []
            buffer.reserveCapacity(16)
            Self.record("IETF.RFC.`3596`.AAAA.serialize(_:into:)", expected: 0) {
                buffer.removeAll(keepingCapacity: true)
                IETF.RFC.`3596`.AAAA.serialize(record, into: &buffer)
                Benchmark.consume(buffer.count)
            }
        }
    }
#endif
