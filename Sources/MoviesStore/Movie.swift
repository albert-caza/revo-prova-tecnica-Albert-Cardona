//
//  Movie.swift
//  RevoProvaTecnica
//
//  Created by Albert Cardona Zaera on 16/12/26.
//

class Movie {
    static let childrens = 2
    static let newRelease = 1
    static let regular = 0

    private let title: String
    private var priceCode: Int

    init(title: String, priceCode: Int) {
        self.title = title
        self.priceCode = priceCode
    }

    func getPriceCode() -> Int {
        return priceCode
    }

    func setPriceCode(_ arg: Int) {
        priceCode = arg
    }

    func getTitle() -> String {
        return title
    }
}
