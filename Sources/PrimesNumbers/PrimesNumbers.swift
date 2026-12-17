// PrimesNumbers

public func primes(upTo limit: Int) -> [Int] {
    guard limit >= 2 else { return [] }
    return (2...limit).filter(isPrime)
}

private func isPrime(_ number: Int) -> Bool {
    (2..<number)
        .prefix { $0 * $0 <= number }
        .allSatisfy { number % $0 != 0 }
}
