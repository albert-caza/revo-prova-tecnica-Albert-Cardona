//
//  Customer.swift
//  RevoProvaTecnica
//
//  Created by Albert Cardona Zaera on 16/12/26.
//

class Customer {
    private let name: String
    private var rentals: [Rental] = []

    init(name: String) {
        self.name = name
    }

    func addRental(_ arg: Rental) {
        rentals.append(arg)
    }

    func getName() -> String {
        return name
    }

    func statement() -> String {
        var totalAmount = 0.0
        var totalPoints = 0
        var result = "Rental Record for \(getName())\n"

        for each in rentals {
            let thisAmount = each.amount()
            totalPoints += each.points()

            // show figures for this rental
            result += "\t\(each.getMovie().getTitle())\t\(thisAmount)\n"
            totalAmount += thisAmount
        }

        // add footer lines
        result += "Amount owed is \(totalAmount)\n"
        result += "You earned \(totalPoints) frequent renter points"

        return result
    }
}
