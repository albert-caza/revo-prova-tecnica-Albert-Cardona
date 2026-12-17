//
//  Rental.swift
//  RevoProvaTecnica
//
//  Created by Albert Cardona Zaera on 16/12/26.
//

class Rental {
    private let movie: Movie
    private let daysRented: Int

    init(movie: Movie, daysRented: Int) {
        self.movie = movie
        self.daysRented = daysRented
    }

    func getDaysRented() -> Int {
        return daysRented
    }

    func getMovie() -> Movie {
        return movie
    }
    
    func amount() -> Double {
        return movie.amount(forDays: daysRented)
    }

    func points() -> Int {
        return movie.points(forDays: daysRented)
    }
}
