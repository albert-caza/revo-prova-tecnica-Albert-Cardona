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
        var frequentRenterPoints = 0
        var result = "Rental Record for \(getName())\n"

        for each in rentals {
            var thisAmount = 0.0

            // determine amounts for each line
            switch each.getMovie().getPriceCode() {
            case Movie.regular:
                thisAmount += 2
                if each.getDaysRented() > 2 {
                    thisAmount += Double(each.getDaysRented() - 2) * 1.5
                }
            case Movie.newRelease:
                thisAmount += Double(each.getDaysRented()) * 3
            case Movie.childrens:
                thisAmount += 1.5
                if each.getDaysRented() > 3 {
                    thisAmount += Double(each.getDaysRented() - 3) * 1.5
                }
            default:
                break
            }

            // add frequent renter points
            frequentRenterPoints += 1
            // add bonus for a two day new release rental
            if each.getMovie().getPriceCode() == Movie.newRelease && each.getDaysRented() > 1 {
                frequentRenterPoints += 1
            }

            // show figures for this rental
            result += "\t\(each.getMovie().getTitle())\t\(thisAmount)\n"
            totalAmount += thisAmount
        }

        // add footer lines
        result += "Amount owed is \(totalAmount)\n"
        result += "You earned \(frequentRenterPoints) frequent renter points"

        return result
    }
}
