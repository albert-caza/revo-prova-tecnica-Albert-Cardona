// MoviesStore

let customer = Customer(name: "Albert")

customer.addRental(Rental(movie: Movie(title: "Matrix", price: RegularPrice()), daysRented: 3))
customer.addRental(Rental(movie: Movie(title: "Dune 2", price: NewReleasePrice()), daysRented: 2))
customer.addRental(Rental(movie: Movie(title: "Shrek", price: ChildrensPrice()), daysRented: 4))

print(customer.statement())
