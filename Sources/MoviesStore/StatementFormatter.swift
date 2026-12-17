//
//  StatementFormatter.swift
//  RevoProvaTecnica
//
//  Created by Albert Cardona Zaera on 17/12/26.
//

//MARK: DATA

struct StatementLine {
    let title: String
    let amount: Double
}

struct StatementData {
    let customerName: String
    let lines: [StatementLine]
    let totalAmount: Double
    let frequentRenterPoints: Int
}

//MARK: PROTOCOL

protocol StatementFormatter {
    func format(_ data: StatementData) -> String
}

struct TextStatementFormatter: StatementFormatter {
    func format(_ data: StatementData) -> String {
        let lines = data.lines
            .map { "\t\($0.title)\t\($0.amount)\n" }
            .joined()

        return "Rental Record for \(data.customerName)\n"
            + lines
            + "Amount owed is \(data.totalAmount)\n"
            + "You earned \(data.frequentRenterPoints) frequent renter points"
    }
}

struct HtmlStatementFormatter: StatementFormatter {
    func format(_ data: StatementData) -> String {
        let items = data.lines
            .map { "  <li>\($0.title): \($0.amount)</li>\n" }
            .joined()

        return "<h1>Rental Record for <em>\(data.customerName)</em></h1>\n"
            + "<ul>\n"
            + items
            + "</ul>\n"
            + "<p>Amount owed is <em>\(data.totalAmount)</em></p>\n"
            + "<p>You earned <em>\(data.frequentRenterPoints)</em> frequent renter points</p>"
    }
}

struct XmlStatementFormatter: StatementFormatter {
    func format(_ data: StatementData) -> String {
        let rentals = data.lines
            .map {
                "    <rental>\n"
                + "      <title>\($0.title)</title>\n"
                + "      <amount>\($0.amount)</amount>\n"
                + "    </rental>\n"
            }
            .joined()

        return "<statement>\n"
            + "  <customer>\(data.customerName)</customer>\n"
            + "  <rentals>\n"
            + rentals
            + "  </rentals>\n"
            + "  <totalAmount>\(data.totalAmount)</totalAmount>\n"
            + "  <frequentRenterPoints>\(data.frequentRenterPoints)</frequentRenterPoints>\n"
            + "</statement>"
    }
}
