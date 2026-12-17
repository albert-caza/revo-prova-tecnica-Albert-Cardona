// MoviesStore

let customer = Customer(name: "Albert")

customer.addRental(Rental(movie: Movie(title: "Matrix", price: RegularPrice()), daysRented: 3))
customer.addRental(Rental(movie: Movie(title: "Dune 2", price: NewReleasePrice()), daysRented: 2))
customer.addRental(Rental(movie: Movie(title: "Shrek", price: ChildrensPrice()), daysRented: 4))

let customer2 = Customer(name: "Cardona")
customer2.addRental(Rental(movie: Movie(title: "Casablanca", price: ClassicPrice()), daysRented: 5))
customer2.addRental(Rental(movie: Movie(title: "Planet Earth", price: DocumentaryPrice()), daysRented: 3))
customer2.addRental(Rental(movie: Movie(title: "Gala Premiere", price: PremiumPrice()), daysRented: 1))

print(customer.statement()) // Per defecte TextStatementFormatter
//print(customer.statement(formatter: HtmlStatementFormatter()))
//print(customer.statement(formatter: XmlStatementFormatter()))

print("--------------------------------")
print(customer2.statement(formatter: HtmlStatementFormatter()))
