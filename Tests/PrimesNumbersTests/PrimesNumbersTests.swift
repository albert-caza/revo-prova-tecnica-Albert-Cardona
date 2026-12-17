import XCTest
@testable import PrimesNumbers

final class PrimesNumbersTests: XCTestCase {
    
    func test_primes_upToOne() {
        XCTAssertEqual(primes(upTo: 1), [])
    }
    
    func test_primes_upTotwo() {
        XCTAssertEqual(primes(upTo: 2), [2])
    }
    
    func test_primes_upToThree() {
        XCTAssertEqual(primes(upTo: 3), [2, 3])
    }
    
    func test_primes_upToFour() {
        XCTAssertEqual(primes(upTo: 4), [2, 3])
    }
    
    func test_primes_upToNine() {
        XCTAssertEqual(primes(upTo: 9), [2, 3, 5, 7])
    }
    
    func test_primes_upToTen() {
        XCTAssertEqual(primes(upTo: 10), [2, 3, 5, 7])
    }
    
    func test_primes_upToTwentyFive() {
        XCTAssertEqual(primes(upTo: 25), [2, 3, 5, 7, 11, 13, 17, 19, 23])
    }
    
    func test_primes_upToThirty() {
        XCTAssertEqual(primes(upTo: 30), [2, 3, 5, 7, 11, 13, 17, 19, 23, 29])
    }
    
    func test_primes_upToZero() {
        XCTAssertEqual(primes(upTo: 0), [])
    }
    
    func test_primes_upToMinusTwo() {
        XCTAssertEqual(primes(upTo: -2), [])
    }
    
}
