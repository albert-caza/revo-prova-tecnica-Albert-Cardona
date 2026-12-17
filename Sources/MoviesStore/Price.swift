//
//  Price.swift
//  RevoProvaTecnica
//
//  Created by Albert Cardona Zaera on 17/12/26.
//


protocol Price {
    func amount(forDays days: Int) -> Double
    func points(forDays days: Int) -> Int
}

struct RegularPrice: Price {
    func amount(forDays days: Int) -> Double {
        var result = 2.0
        if days > 2 {
            result += Double(days - 2) * 1.5
        }
        return result
    }

    func points(forDays days: Int) -> Int {
        return 1
    }
}

struct NewReleasePrice: Price {
    func amount(forDays days: Int) -> Double {
        return Double(days) * 3
    }

    func points(forDays days: Int) -> Int {
        return days > 1 ? 2 : 1
    }
}

struct ChildrensPrice: Price {
    func amount(forDays days: Int) -> Double {
        var result = 1.5
        if days > 3 {
            result += Double(days - 3) * 1.5
        }
        return result
    }

    func points(forDays days: Int) -> Int {
        return 1
    }
}

struct ClassicPrice: Price {
    // 2.0 els 3 primers dies, 1.0 per cada dia extra
    func amount(forDays days: Int) -> Double {
        return 2.0 + Double(max(0, days - 3)) * 1.0
    }

    func points(forDays days: Int) -> Int {
        return 1
    }
}

struct DocumentaryPrice: Price {
    // 1.0 per dia
    func amount(forDays days: Int) -> Double {
        return Double(days) * 1.0
    }

    func points(forDays days: Int) -> Int {
        return 1
    }
}

struct PremiumPrice: Price {
    // 5.0 fixos, i 3 punts per lloguer
    func amount(forDays days: Int) -> Double {
        return 5.0
    }

    func points(forDays days: Int) -> Int {
        return 3
    }
}
