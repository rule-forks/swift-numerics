// The calls of `RealModule` that `rule codes allocations --count` cannot write itself. The tool's own file also imports
// the numeric package, whose `Double.sin` and the like make its calls ambiguous; this one imports `RealModule` alone.
// The fork and the original are counted with this same file.
#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import RealModule
    import Testing

    extension Allocations {
        @Test
        func `count the elementary functions of Float`() {
            let inside = Self.apart { Float(0.5) }
            let above = Self.apart { Float(1.5) }
            Self.record("Float.cos(_:)", expected: 0) { Benchmark.consume(Float.cos(inside)) }
            Self.record("Float.sin(_:)", expected: 0) { Benchmark.consume(Float.sin(inside)) }
            Self.record("Float.tan(_:)", expected: 0) { Benchmark.consume(Float.tan(inside)) }
            Self.record("Float.acos(_:)", expected: 0) { Benchmark.consume(Float.acos(inside)) }
            Self.record("Float.asin(_:)", expected: 0) { Benchmark.consume(Float.asin(inside)) }
            Self.record("Float.atan(_:)", expected: 0) { Benchmark.consume(Float.atan(inside)) }
            Self.record("Float.cosh(_:)", expected: 0) { Benchmark.consume(Float.cosh(inside)) }
            Self.record("Float.sinh(_:)", expected: 0) { Benchmark.consume(Float.sinh(inside)) }
            Self.record("Float.tanh(_:)", expected: 0) { Benchmark.consume(Float.tanh(inside)) }
            Self.record("Float.acosh(_:)", expected: 0) { Benchmark.consume(Float.acosh(above)) }
            Self.record("Float.asinh(_:)", expected: 0) { Benchmark.consume(Float.asinh(inside)) }
            Self.record("Float.atanh(_:)", expected: 0) { Benchmark.consume(Float.atanh(inside)) }
            Self.record("Float.exp(_:)", expected: 0) { Benchmark.consume(Float.exp(inside)) }
            Self.record("Float.log(_:)", expected: 0) { Benchmark.consume(Float.log(inside)) }
            Self.record("Float.exp2(_:)", expected: 0) { Benchmark.consume(Float.exp2(inside)) }
            Self.record("Float.log2(_:)", expected: 0) { Benchmark.consume(Float.log2(inside)) }
            Self.record("Float.log10(_:)", expected: 0) { Benchmark.consume(Float.log10(inside)) }
        }

        @Test
        func `count the elementary functions of Double`() {
            let inside = Self.apart { Double(0.5) }
            let above = Self.apart { Double(1.5) }
            Self.record("Double.cos(_:)", expected: 0) { Benchmark.consume(Double.cos(inside)) }
            Self.record("Double.sin(_:)", expected: 0) { Benchmark.consume(Double.sin(inside)) }
            Self.record("Double.tan(_:)", expected: 0) { Benchmark.consume(Double.tan(inside)) }
            Self.record("Double.acos(_:)", expected: 0) { Benchmark.consume(Double.acos(inside)) }
            Self.record("Double.asin(_:)", expected: 0) { Benchmark.consume(Double.asin(inside)) }
            Self.record("Double.atan(_:)", expected: 0) { Benchmark.consume(Double.atan(inside)) }
            Self.record("Double.cosh(_:)", expected: 0) { Benchmark.consume(Double.cosh(inside)) }
            Self.record("Double.sinh(_:)", expected: 0) { Benchmark.consume(Double.sinh(inside)) }
            Self.record("Double.tanh(_:)", expected: 0) { Benchmark.consume(Double.tanh(inside)) }
            Self.record("Double.acosh(_:)", expected: 0) { Benchmark.consume(Double.acosh(above)) }
            Self.record("Double.asinh(_:)", expected: 0) { Benchmark.consume(Double.asinh(inside)) }
            Self.record("Double.atanh(_:)", expected: 0) { Benchmark.consume(Double.atanh(inside)) }
            Self.record("Double.exp(_:)", expected: 0) { Benchmark.consume(Double.exp(inside)) }
            Self.record("Double.log(_:)", expected: 0) { Benchmark.consume(Double.log(inside)) }
            Self.record("Double.exp2(_:)", expected: 0) { Benchmark.consume(Double.exp2(inside)) }
            Self.record("Double.log2(_:)", expected: 0) { Benchmark.consume(Double.log2(inside)) }
            Self.record("Double.log10(_:)", expected: 0) { Benchmark.consume(Double.log10(inside)) }
        }

        #if !((os(macOS) || targetEnvironment(macCatalyst)) && arch(x86_64))
        @Test
        func `count the elementary functions of Float16`() {
            let inside = Self.apart { Float16(0.5) }
            let above = Self.apart { Float16(1.5) }
            Self.record("Float16.cos(_:)", expected: 0) { Benchmark.consume(Float16.cos(inside)) }
            Self.record("Float16.sin(_:)", expected: 0) { Benchmark.consume(Float16.sin(inside)) }
            Self.record("Float16.tan(_:)", expected: 0) { Benchmark.consume(Float16.tan(inside)) }
            Self.record("Float16.acos(_:)", expected: 0) { Benchmark.consume(Float16.acos(inside)) }
            Self.record("Float16.asin(_:)", expected: 0) { Benchmark.consume(Float16.asin(inside)) }
            Self.record("Float16.atan(_:)", expected: 0) { Benchmark.consume(Float16.atan(inside)) }
            Self.record("Float16.cosh(_:)", expected: 0) { Benchmark.consume(Float16.cosh(inside)) }
            Self.record("Float16.sinh(_:)", expected: 0) { Benchmark.consume(Float16.sinh(inside)) }
            Self.record("Float16.tanh(_:)", expected: 0) { Benchmark.consume(Float16.tanh(inside)) }
            Self.record("Float16.acosh(_:)", expected: 0) { Benchmark.consume(Float16.acosh(above)) }
            Self.record("Float16.asinh(_:)", expected: 0) { Benchmark.consume(Float16.asinh(inside)) }
            Self.record("Float16.atanh(_:)", expected: 0) { Benchmark.consume(Float16.atanh(inside)) }
            Self.record("Float16.exp(_:)", expected: 0) { Benchmark.consume(Float16.exp(inside)) }
            Self.record("Float16.log(_:)", expected: 0) { Benchmark.consume(Float16.log(inside)) }
            Self.record("Float16.exp2(_:)", expected: 0) { Benchmark.consume(Float16.exp2(inside)) }
            Self.record("Float16.log2(_:)", expected: 0) { Benchmark.consume(Float16.log2(inside)) }
            Self.record("Float16.log10(_:)", expected: 0) { Benchmark.consume(Float16.log10(inside)) }
        }
        #endif

        #if (arch(i386) || arch(x86_64)) && !os(Windows) && !os(Android)
        @Test
        func `count the elementary functions of Float80`() {
            let inside = Self.apart { Float80(0.5) }
            let above = Self.apart { Float80(1.5) }
            Self.record("Float80.cos(_:)", expected: 0) { Benchmark.consume(Float80.cos(inside)) }
            Self.record("Float80.sin(_:)", expected: 0) { Benchmark.consume(Float80.sin(inside)) }
            Self.record("Float80.tan(_:)", expected: 0) { Benchmark.consume(Float80.tan(inside)) }
            Self.record("Float80.acos(_:)", expected: 0) { Benchmark.consume(Float80.acos(inside)) }
            Self.record("Float80.asin(_:)", expected: 0) { Benchmark.consume(Float80.asin(inside)) }
            Self.record("Float80.atan(_:)", expected: 0) { Benchmark.consume(Float80.atan(inside)) }
            Self.record("Float80.cosh(_:)", expected: 0) { Benchmark.consume(Float80.cosh(inside)) }
            Self.record("Float80.sinh(_:)", expected: 0) { Benchmark.consume(Float80.sinh(inside)) }
            Self.record("Float80.tanh(_:)", expected: 0) { Benchmark.consume(Float80.tanh(inside)) }
            Self.record("Float80.acosh(_:)", expected: 0) { Benchmark.consume(Float80.acosh(above)) }
            Self.record("Float80.asinh(_:)", expected: 0) { Benchmark.consume(Float80.asinh(inside)) }
            Self.record("Float80.atanh(_:)", expected: 0) { Benchmark.consume(Float80.atanh(inside)) }
            Self.record("Float80.exp(_:)", expected: 0) { Benchmark.consume(Float80.exp(inside)) }
            Self.record("Float80.log(_:)", expected: 0) { Benchmark.consume(Float80.log(inside)) }
            Self.record("Float80.exp2(_:)", expected: 0) { Benchmark.consume(Float80.exp2(inside)) }
            Self.record("Float80.log2(_:)", expected: 0) { Benchmark.consume(Float80.log2(inside)) }
            Self.record("Float80.log10(_:)", expected: 0) { Benchmark.consume(Float80.log10(inside)) }
        }
        #endif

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
