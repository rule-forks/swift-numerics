// The calls of `ComplexModule` that `rule codes allocations --count` cannot write itself: it builds no value for a
// decoder, an encoder or a literal's type. The fork and the original are counted with this same file.
#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import ComplexModule
    import Foundation
    import Testing

    extension Allocations {
        @Test
        func `count the coding of a complex number`() throws {
            let value = Self.apart { Complex<Double>(1.5, 2.5) }
            let encoder = JSONEncoder()
            let decoder = JSONDecoder()
            let data = try encoder.encode(value)
            // The counts hold what Foundation's coder allocates around the call, the same for the original.
            Self.record("Complex.encode(to:)", expected: 0) {
                Benchmark.consume(try? encoder.encode(value))
            }
            Self.record("Complex.init(from:)", expected: 0) {
                Benchmark.consume(try? decoder.decode(Complex<Double>.self, from: data))
            }
        }

        @Test
        func `count the complex number of an integer literal`() {
            let value = Self.apart { 3 }
            Self.record("Complex.init(integerLiteral:)", expected: 0) {
                Benchmark.consume(Complex<Double>(integerLiteral: Double.IntegerLiteralType(value)))
            }
        }
    }
#endif
