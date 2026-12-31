// The calls of `RealModule` that `rule codes allocations --count` cannot write itself: it builds no value of `Numeric`
// for them, and no call that tells `Real.reciprocal` from `AlgebraicField.reciprocal`. The fork and the original are
// counted with this same file.
#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import RealModule
    import Testing

    extension Allocations {
        @Test
        func `count the reciprocal and the approximate equality of a real number`() {
            let x = Self.apart { Double(3) }
            let y = Self.apart { Double(3.5) }
            Self.record("Real.reciprocal", expected: 0) { Benchmark.consume(x.reciprocal) }
            Self.record("Numeric.isApproximatelyEqual(to:relativeTolerance:norm:)", expected: 0) {
                Benchmark.consume(x.isApproximatelyEqual(to: y, relativeTolerance: 0.5, norm: \.magnitude))
            }
            Self.record("Numeric.isApproximatelyEqual(to:absoluteTolerance:relativeTolerance:)", expected: 0) {
                Benchmark.consume(x.isApproximatelyEqual(to: y, absoluteTolerance: 1, relativeTolerance: 0.5))
            }
        }
    }
#endif
