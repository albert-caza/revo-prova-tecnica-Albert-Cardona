// ProductsStore

import Foundation

struct Catalog: Decodable {
    let products: [Product]
}

struct Product: Decodable {
    let title: String
    let productType: String
    let variants: [Variant]

    enum CodingKeys: String, CodingKey {
        case title
        case productType = "product_type"
        case variants
    }
}

struct Variant: Decodable {
    let title: String
    let price: Decimal
}

let json = """
{
    "products": [
        {
            "title": "Small Rubber Wallet",
            "product_type": "Wallet",
            "variants": [
                { "title": "Blue", "price": 29.33 },
                { "title": "Turquoise", "price": 18.50 }
            ]
        },
        {
            "title": "Sleek Cotton Shoes",
            "product_type": "Shoes",
            "variants": [
                { "title": "Sky Blue", "price": 20.00 }
            ]
        }
    ]
}
"""

func costLampAndWallet(for products: [Product]) -> Decimal {
    products
        .filter { $0.productType == "Wallet" || $0.productType == "Lamp"}
        .flatMap(\.variants)
        .map(\.price)
        .reduce(0, +)
}

do {
    let catalog = try JSONDecoder().decode(Catalog.self, from: Data(json.utf8))
    let products: [Product] = catalog.products


    print("------------------------ProductsStore--------------------------")
    print("Products Store cost:", costLampAndWallet(for: products))
    print("--------------------------------------------------------------")
} catch {
    print("Error:", error)
}
