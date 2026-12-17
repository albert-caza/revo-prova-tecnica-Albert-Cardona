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

    func statement(formatter: StatementFormatter = TextStatementFormatter()) -> String {
        formatter.format(statementData())
    }

    private func statementData() -> StatementData {
        let lines = rentals.map {
            StatementLine(title: $0.getMovie().getTitle(), amount: $0.amount())
        }

        return StatementData(
            customerName: name,
            lines: lines,
            totalAmount: lines.map(\.amount).reduce(0, +),
            frequentRenterPoints: rentals.map { $0.points() }.reduce(0, +)
        )
    }
}
