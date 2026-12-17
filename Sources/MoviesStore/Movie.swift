//
//  Movie.swift
//  RevoProvaTecnica
//
//  Created by Albert Cardona Zaera on 16/12/26.
//

class Movie {
    private let title: String
    private var price: Price

    init(title: String, price: Price) {
        self.title = title
        self.price = price
    }

    func getTitle() -> String {
        return title
    }
   
    func setPrice(to newPrice: Price) {
        price = newPrice
    }
    
    func amount(forDays days: Int) -> Double {
        return price.amount(forDays: days)
    }

    func points(forDays days: Int) -> Int {
        return price.points(forDays: days)
    }
}
